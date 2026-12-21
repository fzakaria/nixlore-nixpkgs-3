From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] linux/kernel: merge overrides before Kconfig resolves dependent defaults
Date: Mon, 21 Dec 2026 23:11:50 +0000
Message-ID: <605757.patch.ed85873e5f99@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/ed85873e5f9949cbf53194eba3bb5663b066d7c8
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading an expanded .config back as input froze defaults before their
dependencies were set. Merge overrides into the raw defconfig and let
Kconfig choose modules while resolving dependencies. Ordinary defconfigs
now need one Kconfig invocation. For targets such as tinyconfig, use the
seed they generate once the target finishes.

Linux defaults NF_CONNTRACK_SECMARK to y only when NETFILTER_ADVANCED is
off. Request it explicitly so xt_CONNSECMARK remains available when
Kconfig recomputes defaults.

Assisted-by: Codex with GPT-6.3-astra
---
 doc/packages/linux.section.md                 |   6 +-
 .../linux/kernel/common-config.nix            |   2 +
 .../linux/kernel/generate-config.py           | 192 ++++++++----------
 pkgs/os-specific/linux/kernel/generic.nix     |  40 ++--
 .../linux/kernel/nixpkgs-config.patch         |  70 +++++++
 .../linux/kernel/test-generate-config.py      | 184 +++++++++++++++++
 6 files changed, 372 insertions(+), 122 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/nixpkgs-config.patch
 create mode 100644 pkgs/os-specific/linux/kernel/test-generate-config.py

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index e408422d3799..60fb4d25384f 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -14,6 +14,11 @@ The kernel derivation created with `pkgs.buildLinux` exports an attribute `featu
 
 If you are using a kernel packaged in Nixpkgs, you can customize it by overriding its arguments. For details on how each argument affects the generated kernel, refer to [the `pkgs.buildLinux` source code](https://github.com/NixOS/nixpkgs/blob/d77bda728d5041c1294a68fb25c79e2d161f62b9/pkgs/os-specific/linux/kernel/generic.nix).
 
+The builder merges `structuredExtraConfig` and legacy `extraConfig` settings into the architecture's defconfig before Kconfig resolves defaults.
+With `autoModules = true`, the builder requests modules wherever possible unless you explicitly set the option.
+Set `preferBuiltin = true` to keep built-in defaults when automatically selecting modules.
+Kconfig still enforces dependencies. For example, a driver that depends on a module may itself only be available as a module.
+
 :::{.example #ex-overriding-kernel-derivation}
 
 # Overriding the kernel derivation
@@ -24,7 +29,6 @@ Assuming you are using the kernel from `pkgs.linux_latest`:
 pkgs.linux_latest.override {
   ignoreConfigErrors = true;
   autoModules = false;
-  kernelPreferBuiltin = true;
   structuredExtraConfig = with lib.kernel; {
     DEBUG_KERNEL = yes;
     FRAME_POINTER = yes;
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 46f90e041f4d..b26188de1a2f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -350,6 +350,8 @@ let
       NETFILTER = yes;
       NETFILTER_ADVANCED = yes;
       # Core Netfilter Configuration
+      # NETFILTER_ADVANCED disables the default needed by xt_CONNSECMARK.
+      NF_CONNTRACK_SECMARK = option yes;
       NF_CONNTRACK_ZONES = yes;
       NF_CONNTRACK_EVENTS = yes;
       NF_CONNTRACK_TIMEOUT = yes;
diff --git a/pkgs/os-specific/linux/kernel/generate-config.py b/pkgs/os-specific/linux/kernel/generate-config.py
index 4801ad4bfab8..483eb512da90 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.py
+++ b/pkgs/os-specific/linux/kernel/generate-config.py
@@ -1,10 +1,13 @@
-"""Answer make config prompts using the architecture defaults and Nixpkgs overrides."""
+"""Merge Nixpkgs settings into the architecture's *unexpanded* defconfig.
+
+Kconfig calls us after parsing the menu, before reading any user values.
+Only the seed and explicit overrides should count as user values. In
+particular, writing out defaults here would freeze dependencies too early.
+"""
 
 import json
 import os
 import re
-import shlex
-import subprocess
 import sys
 from pathlib import Path
 
@@ -34,83 +37,18 @@ def read_settings(path):
     return settings
 
 
-def answer_prompts(proc, settings, auto_modules, prefer_builtin):
-    debug = os.environ.get("DEBUG")
+def read_symbols(lines):
+    types = {}
     choices = {}
-    previous = None
-    line = bytearray()
-    while char := proc.stdout.read(1):
-        line.extend(char)
-        if char == b"\n":
-            text = line.decode()
-            if debug:
-                print(f"GOT: {text}", end="", file=sys.stderr)
-            match = re.fullmatch(
-                r"\s*>?\s*(\d+)\.\s+.*?\(([A-Za-z0-9_]+)\)(?:\s+\(NEW\))?\s*", text
-            )
-            if match:
-                choices[match[2]] = match[1]
-            else:
-                choices.clear()
-            line.clear()
-        elif line.endswith(b"###"):
-            text = line.decode()
-            line.clear()
-            answer = ""
-            if match := re.search(r"(.*) \(([A-Za-z0-9_]+)\) \[(.*)\].*###$", text):
-                question, name, alternatives = match.groups()
-                if (
-                    auto_modules
-                    and re.fullmatch(r"(\w/)+m/(\w/)*\?", alternatives)
-                    and not (prefer_builtin and "Y" in alternatives)
-                ):
-                    answer = "m"
-                if name in settings:
-                    answer = settings[name][0]
-                if previous == (question, name):
-                    sys.exit(f"repeated question: {question}")
-                previous = question, name
-            elif match := re.search(r"choice\[(.*)\]: ###$", text):
-                for name, number in choices.items():
-                    if name in settings and settings[name][0] == "y":
-                        if answer:
-                            sys.exit("conflicting answers!")
-                        answer = number
-                if "-" not in match[1]:
-                    choices.clear()
-                    continue
-            elif not re.search(r"(.*) \[(.*)\] ###$", text):
-                print(
-                    f"don't know how to answer this question: {text}", file=sys.stderr
-                )
-            if debug:
-                print(f"QUESTION: {text}, ANSWER: {answer}", file=sys.stderr)
-            proc.stdin.write((answer + "\n").encode())
-            proc.stdin.flush()
-            choices.clear()
-
-
-def run_config(root, settings):
-    command = [
-        "make",
-        "-C",
-        os.environ["SRC"],
-        f"O={root}",
-        "config",
-        "SHELL=bash",
-        "ARCH=" + os.environ["ARCH"],
-        "CROSS_COMPILE=" + os.environ["CROSS_COMPILE"],
-        *shlex.split(os.environ["MAKE_FLAGS"]),
-    ]
-    with subprocess.Popen(
-        command, stdin=subprocess.PIPE, stdout=subprocess.PIPE
-    ) as proc:
-        answer_prompts(
-            proc,
-            settings,
-            os.environ["AUTO_MODULES"] == "1",
-            os.environ["PREFER_BUILTIN"] == "1",
-        )
+    transitional = set()
+    for line in lines:
+        name, kind, choice, *flags = line.split()
+        types[name] = kind
+        if "transitional" in flags:
+            transitional.add(name)
+        if choice != "0":
+            choices[name] = choice
+    return types, choices, transitional
 
 
 def parse_line(line):
@@ -121,7 +59,48 @@ def parse_line(line):
     return None, None
 
 
-def check(config, settings, ignore_errors):
+def merge(seed, settings, types, choices, transitional, auto_modules, prefer_builtin):
+    selected = {}
+    for name, (value, _) in settings.items():
+        if name in choices and value == "y":
+            group = choices[name]
+            if group in selected:
+                sys.exit(f"conflicting choice: {selected[group]} and {name}")
+            selected[group] = name
+
+    # With loadable modules disabled, tristates act as booleans. Keep
+    # their seed values in that case, just as for ordinary booleans.
+    if "MODULES" in settings:
+        auto_modules &= settings["MODULES"][0] == "y"
+    else:
+        auto_modules &= "CONFIG_MODULES=y" in seed
+
+    for line in seed:
+        name, value = parse_line(line)
+        if name in settings or choices.get(name) in selected:
+            continue
+        # Leave automatic module selection to Kconfig, which knows whether
+        # modules are available and whether a dependency forces a built-in.
+        if (
+            auto_modules
+            and types.get(name) == "tristate"
+            and name not in transitional
+            and name not in choices
+            and not (prefer_builtin and value == "y")
+        ):
+            continue
+        yield line
+
+    for name, (value, _) in settings.items():
+        kind = types.get(name)
+        if kind is None:
+            continue  # Report unknown options together during validation.
+        if kind == "string":
+            value = '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'
+        yield f"CONFIG_{name}={value}"
+
+
+def check(config, settings, types, ignore_errors):
     actual = {}
     for line in config:
         name, value = parse_line(line)
@@ -133,40 +112,49 @@ def check(config, settings, ignore_errors):
     failed = False
     for name, (wanted, optional) in sorted(settings.items()):
         got = actual.get(name)
+        if got == wanted:
+            continue
         if got is None:
-            message = f"unused option: {name}"
-        elif got != wanted:
+            reason = "unmet dependencies" if name in types else "unknown symbol"
+            message = f"unused option: {name} ({reason}, wanted {wanted!r})"
+        else:
             message = (
                 f"option not set correctly: {name} (wanted {wanted!r}, got {got!r})"
             )
-        else:
-            continue
         warning = optional or ignore_errors
         print("warning:" if warning else "error:", message, file=sys.stderr)
         failed |= not warning
     return failed
 
 
-def main():
-    root = Path(os.environ["BUILD_ROOT"])
+def main(mode):
     settings = read_settings(Path(os.environ["NIX_ATTRS_JSON_FILE"]))
-    # The first pass can make additional questions visible in the second.
-    run_config(root, settings)
-    run_config(root, settings)
-
-    # An empty answer keeps the default. Clear explicitly empty strings
-    # after make config, including nonempty architecture defaults.
-    path = root / ".config"
-    config = path.read_text().splitlines()
-    for i, line in enumerate(config):
-        name, _ = parse_line(line)
-        if line.startswith("CONFIG_") and name in settings and settings[name][0] == "":
-            config[i] = f'CONFIG_{name}=""'
-    path.write_text("\n".join(config) + "\n")
-    return (
-        255 if check(config, settings, os.environ["ignoreConfigErrors"] == "1") else 0
+    types, choices, transitional = read_symbols(
+        Path(".nixpkgs-symbols").read_text().splitlines()
     )
+    if mode == "check":
+        return check(
+            Path(".config").read_text().splitlines(),
+            settings,
+            types,
+            os.environ.get("ignoreConfigErrors") == "1",
+        )
+
+    seed = Path(os.environ["NIXPKGS_DEFCONFIG"])
+    if not seed.exists():
+        seed = Path(os.environ["srctree"]) / seed
+    with Path(".nixpkgs-config").open("w") as output:
+        for line in merge(
+            seed.read_text().splitlines(),
+            settings,
+            types,
+            choices,
+            transitional,
+            os.environ["AUTO_MODULES"] == "1",
+            os.environ["PREFER_BUILTIN"] == "1",
+        ):
+            print(line, file=output)
 
 
 if __name__ == "__main__":
-    sys.exit(main())
+    sys.exit(main(sys.argv[1]))
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index d09ce797c846..a7847ff5db90 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -173,28 +173,25 @@ lib.makeOverridable (
           ;
       };
 
-      postPatch = kernel.postPatch + ''
-        # Patch kconfig to print "###" after every question so that
-        # generate-config.py from the generic builder can answer them.
-        sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
-      '';
-
-      inherit (kernel) src patches;
+      inherit (kernel) src postPatch;
+      patches = kernel.patches ++ [ ./nixpkgs-config.patch ];
 
       buildPhase = ''
         export buildRoot="''${buildRoot:-build}"
-
-        # Get a basic config file for later refinement with $generateConfig.
-        make "''${makeFlags[@]}" \
-            -C . O="$buildRoot" ${defconfig} \
-            ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
-
-        # Create the config file.
-        echo "generating kernel configuration..."
-        DEBUG=1 ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
-          AUTO_MODULES=$autoModules \
-          PREFER_BUILTIN=$preferBuiltin BUILD_ROOT="$buildRoot" SRC=. MAKE_FLAGS="''${makeFlags[*]@Q}" \
-          python3 $generateConfig
+        configFlags=(
+          "''${makeFlags[@]}" O="$buildRoot" SHELL=bash
+          ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix}
+        )
+
+        # Merge before Kconfig expands defaults. Custom targets such as
+        # tinyconfig generate a seed themselves instead of reading a defconfig.
+        export NIXPKGS_GENERATOR="$generateConfig"
+        export AUTO_MODULES="$autoModules" PREFER_BUILTIN="$preferBuiltin"
+        make "''${configFlags[@]}" ${defconfig}
+        if [[ ! -e "$buildRoot/.nixpkgs-symbols" ]]; then
+          NIXPKGS_USE_SEED=1 make "''${configFlags[@]}" olddefconfig
+        fi
+        (cd "$buildRoot" && python3 "$generateConfig" check)
       ''
       + lib.optionalString stdenv.cc.isClang ''
         if ! grep -Fq CONFIG_CC_IS_CLANG=y $buildRoot/.config; then
@@ -359,6 +356,11 @@ lib.makeOverridable (
             in
             {
               inherit versionDoesNotDependOnPatchesEtc;
+              generateConfig = configfile.overrideAttrs (prev: {
+                buildPhase = prev.buildPhase + ''
+                  KCONFIG_CONF="$buildRoot/scripts/kconfig/conf" python3 ${./test-generate-config.py}
+                '';
+              });
               testsForKernel = nixosTests.kernel-generic.passthru.testsForKernel overridableKernel;
               # Disabled by default, because the infinite recursion is hard to understand. The other test's error is better and produces a shorter trace.
               # inherit versionDoesNotDependOnPatchesEtcNixOS;
diff --git a/pkgs/os-specific/linux/kernel/nixpkgs-config.patch b/pkgs/os-specific/linux/kernel/nixpkgs-config.patch
new file mode 100644
index 000000000000..f5fab74b3023
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/nixpkgs-config.patch
@@ -0,0 +1,70 @@
+--- a/scripts/kconfig/conf.c
++++ b/scripts/kconfig/conf.c
+@@ -47,4 +47,27 @@
+ static char line[PATH_MAX];
+ static struct menu *rootEntry;
++
++/* Report each symbol's name, type and choice group before reading the seed. */
++static void nixpkgs_symbols(FILE *out, struct menu *menu, unsigned int group)
++{
++	static unsigned int next_group;
++	struct menu *child;
++
++	if (menu->sym)
++		group = sym_is_choice(menu->sym) ? ++next_group : 0;
++	for (child = menu->list; child; child = child->next) {
++		struct symbol *sym = child->sym;
++
++		if (sym && sym->name) {
++			fprintf(out, "%s %s %u", sym->name, sym_type_name(sym->type), group);
++#ifdef SYMBOL_TRANS
++			if (sym->flags & SYMBOL_TRANS)
++				fputs(" transitional", out);
++#endif
++			fputc('\n', out);
++		}
++		nixpkgs_symbols(out, child, group);
++	}
++}
+ 
+ static void print_help(struct menu *menu)
+@@ -741,4 +764,20 @@
+ 	}
+ 	conf_parse(av[optind]);
++
++	if (getenv("NIXPKGS_GENERATOR") &&
++	    (input_mode == defconfig || (input_mode == olddefconfig && getenv("NIXPKGS_USE_SEED")))) {
++		FILE *out = fopen(".nixpkgs-symbols", "w");
++
++		if (!out) {
++			perror(".nixpkgs-symbols");
++			return 1;
++		}
++		nixpkgs_symbols(out, &rootmenu, 0);
++		if (fclose(out) || setenv("NIXPKGS_DEFCONFIG", defconfig_file ?: ".config", 1) ||
++		    system("python3 \"$NIXPKGS_GENERATOR\" merge"))
++			return 1;
++		input_mode = defconfig;
++		defconfig_file = ".nixpkgs-config";
++	}
+ 	//zconfdump(stdout);
+ 
+--- a/scripts/kconfig/symbol.c
++++ b/scripts/kconfig/symbol.c
+@@ -574,4 +574,16 @@
+ 	sym_validate_range(sym);
+ 
++	/* Let Kconfig migrate legacy values before choosing modules. */
++	if (sym->type == S_TRISTATE && !sym_has_value(sym) &&
++#ifdef SYMBOL_TRANS
++	    !(sym->flags & SYMBOL_TRANS) &&
++#endif
++	    !sym_is_choice(sym) && !sym_is_choice_value(sym) &&
++	    sym_tristate_within_range(sym, mod) &&
++	    getenv("AUTO_MODULES") && *getenv("AUTO_MODULES") == '1' &&
++	    !(sym->curr.tri == yes && getenv("PREFER_BUILTIN") &&
++	      *getenv("PREFER_BUILTIN") == '1'))
++		sym->curr.tri = mod;
++
+ 	if (memcmp(&oldval, &sym->curr, sizeof(oldval))) {
+ 		sym_set_changed(sym);
diff --git a/pkgs/os-specific/linux/kernel/test-generate-config.py b/pkgs/os-specific/linux/kernel/test-generate-config.py
new file mode 100644
index 000000000000..d8e74197b16a
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/test-generate-config.py
@@ -0,0 +1,184 @@
+"""Run directly with Python, or build linux_latest.tests.generateConfig."""
+
+import json
+import os
+import subprocess
+import sys
+import tempfile
+import unittest
+from pathlib import Path
+
+GENERATOR = Path(
+    os.environ.get("NIXPKGS_GENERATOR", Path(__file__).with_name("generate-config.py"))
+).resolve()
+
+
+class GenerateConfig(unittest.TestCase):
+    def setUp(self):
+        directory = tempfile.TemporaryDirectory()
+        self.addCleanup(directory.cleanup)
+        self.root = Path(directory.name)
+        self.env = dict(
+            os.environ,
+            NIXPKGS_DEFCONFIG="defconfig",
+            NIX_ATTRS_JSON_FILE=str(self.root / "settings.json"),
+            AUTO_MODULES="1",
+            PREFER_BUILTIN="",
+            ignoreConfigErrors="",
+        )
+        self.settings()
+        self.write("defconfig", "")
+        self.write(
+            ".nixpkgs-symbols",
+            """\
+DRIVER tristate 0
+FIRST bool 1
+SECOND bool 1
+OTHER bool 2
+TEXT string 0
+SIZE integer 0
+ADDR hex 0
+""",
+        )
+
+    def write(self, name, text):
+        (self.root / name).write_text(text)
+
+    def settings(self, extra="", **values):
+        settings = {
+            key: {"freeform": value, "optional": False} for key, value in values.items()
+        }
+        self.write(
+            "settings.json", json.dumps({"settings": settings, "extraConfig": extra})
+        )
+
+    def run_generator(self, mode, success=True):
+        result = subprocess.run(
+            [sys.executable, GENERATOR, mode],
+            check=False,
+            cwd=self.root,
+            env=self.env,
+            capture_output=True,
+            text=True,
+        )
+        self.assertEqual(result.returncode, 0 if success else 1, result.stderr)
+        return result.stderr
+
+    def merge(self):
+        self.run_generator("merge")
+        return (self.root / ".nixpkgs-config").read_text()
+
+    def test_string_roundtrip(self):
+        self.write("defconfig", 'CONFIG_TEXT="-v8"\n')
+        for text in ["", ' a # "quote" \\ ', "?", "/sbin/modprobe", "0"]:
+            with self.subTest(text=text):
+                self.settings(TEXT=text)
+                config = self.merge()
+                self.assertEqual(config, f"CONFIG_TEXT={json.dumps(text)}\n")
+                self.write(".config", config)
+                self.run_generator("check")
+
+    def test_choices(self):
+        self.write("defconfig", "CONFIG_FIRST=y\nCONFIG_OTHER=y\n")
+        self.settings("SECOND y")
+        self.assertEqual(self.merge(), "CONFIG_OTHER=y\nCONFIG_SECOND=y\n")
+        self.settings("FIRST y\nSECOND y")
+        self.assertIn("FIRST and SECOND", self.run_generator("merge", success=False))
+
+    def test_modules(self):
+        seed = "CONFIG_MODULES=y\nCONFIG_DRIVER=y\n"
+        self.write("defconfig", seed)
+        self.assertEqual(self.merge(), "CONFIG_MODULES=y\n")
+        self.env["PREFER_BUILTIN"] = "1"
+        self.assertEqual(self.merge(), seed)
+        self.env.update(PREFER_BUILTIN="", AUTO_MODULES="")
+        self.assertEqual(self.merge(), seed)
+        self.env["AUTO_MODULES"] = "1"
+        self.settings("DRIVER n")
+        self.assertIn("CONFIG_DRIVER=n", self.merge())
+        self.settings()
+        self.write("defconfig", "CONFIG_DRIVER=y\n")
+        self.assertEqual(self.merge(), "CONFIG_DRIVER=y\n")
+
+    def run_kconfig(self, seed):
+        self.write("defconfig", "CONFIG_MODULES=y\n" + seed)
+        subprocess.run(
+            [
+                Path(os.environ["KCONFIG_CONF"]).resolve(),
+                "--defconfig=defconfig",
+                "Kconfig",
+            ],
+            cwd=self.root,
+            env=self.env,
+            check=True,
+        )
+        self.run_generator("check")
+        return (self.root / ".config").read_text().splitlines()
+
+    @unittest.skipUnless("KCONFIG_CONF" in os.environ, "requires patched Kconfig")
+    def test_transitional_module(self):
+        if "SYMBOL_TRANS" not in Path("scripts/kconfig/expr.h").read_text():
+            self.skipTest("kernel predates transitional symbols")
+        # Like DRM_COREBOOTDRM in Linux 7.4, DRIVER depends on an old name.
+        self.write(
+            "Kconfig",
+            """\
+config MODULES
+    bool "Modules"
+    modules
+config OLD_NAME
+    tristate
+    transitional
+config NEW_NAME
+    tristate "Renamed driver"
+    default OLD_NAME
+config DRIVER
+    tristate "Driver"
+    depends on OLD_NAME
+config OLD_TEXT
+    string
+    transitional
+config NEW_TEXT
+    string "Text"
+    default OLD_TEXT
+""",
+        )
+        self.assertNotIn("CONFIG_DRIVER=m", self.run_kconfig(""))
+        self.assertIn("CONFIG_DRIVER=m", self.run_kconfig("CONFIG_OLD_NAME=m\n"))
+
+    @unittest.skipUnless("KCONFIG_CONF" in os.environ, "requires patched Kconfig")
+    def test_dependent_defaults(self):
+        # Like SND_SEQ_UMP and SND_UMP in Linux 7.4. The dependency
+        # comes later and only becomes active through autoModules.
+        self.write(
+            "Kconfig",
+            """\
+config MODULES
+    bool "Modules"
+    modules
+config FOLLOW_ENABLE
+    bool "Follow explicit setting"
+    default ENABLE
+config FOLLOW
+    bool "Follow driver"
+    default DRIVER
+config DRIVER
+    tristate "Driver"
+    depends on ENABLE
+config ENABLE
+    bool "Enable driver"
+config TEXT
+    string "Text"
+    default "not empty"
+""",
+        )
+        self.settings("ENABLE y", TEXT="")
+        config = self.run_kconfig("")
+        self.assertIn("CONFIG_FOLLOW_ENABLE=y", config)
+        self.assertIn("CONFIG_FOLLOW=y", config)
+        self.assertIn("CONFIG_DRIVER=m", config)
+        self.assertIn('CONFIG_TEXT=""', config)
+
+
+if __name__ == "__main__":
+    unittest.main()

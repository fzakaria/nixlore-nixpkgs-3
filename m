From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] linux/kernel: merge generated seeds during the final olddefconfig
Date: Mon, 21 Dec 2026 23:12:00 +0000
Message-ID: <605757.patch.2755fac592b4@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/2755fac592b4365c07e71fca464390c72c3a85bf
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex with GPT-6.3-astra
---
 pkgs/os-specific/linux/kernel/generic.nix     |  4 +--
 .../linux/kernel/nixpkgs-config.patch         |  5 +--
 .../linux/kernel/test-generate-config.py      | 35 +++++++++++++++----
 3 files changed, 33 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 65316e809678..6c21139d527f 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -183,9 +183,9 @@ lib.makeOverridable (
         ++ lib.optional withRust "RUST_IS_AVAILABLE";
 
       postBuild = ''
-        # Targets like tinyconfig generate their own seed without reading a defconfig.
+        # tinyconfig runs olddefconfig itself. Targets like allnoconfig still need it.
         if [[ ! -e "$buildRoot/.nixpkgs-symbols" ]]; then
-          NIXPKGS_USE_SEED=1 make SHELL="$SHELL" "''${makeFlags[@]}" olddefconfig
+          make SHELL="$SHELL" "''${makeFlags[@]}" olddefconfig
         fi
         (cd "$buildRoot" && python3 "$NIXPKGS_GENERATOR" check)
         for symbol in "''${requiredToolchain[@]}"; do
diff --git a/pkgs/os-specific/linux/kernel/nixpkgs-config.patch b/pkgs/os-specific/linux/kernel/nixpkgs-config.patch
index f5fab74b3023..d9d35d2f9f80 100644
--- a/pkgs/os-specific/linux/kernel/nixpkgs-config.patch
+++ b/pkgs/os-specific/linux/kernel/nixpkgs-config.patch
@@ -28,12 +28,13 @@
 +}
  
  static void print_help(struct menu *menu)
-@@ -741,4 +764,20 @@
+@@ -741,4 +764,21 @@
  	}
  	conf_parse(av[optind]);
 +
 +	if (getenv("NIXPKGS_GENERATOR") &&
-+	    (input_mode == defconfig || (input_mode == olddefconfig && getenv("NIXPKGS_USE_SEED")))) {
++	    (input_mode == defconfig ||
++	     (input_mode == olddefconfig && !strcmp(conf_get_configname(), ".config")))) {
 +		FILE *out = fopen(".nixpkgs-symbols", "w");
 +
 +		if (!out) {
diff --git a/pkgs/os-specific/linux/kernel/test-generate-config.py b/pkgs/os-specific/linux/kernel/test-generate-config.py
index a5a4c06a2404..3a5f03b1c750 100644
--- a/pkgs/os-specific/linux/kernel/test-generate-config.py
+++ b/pkgs/os-specific/linux/kernel/test-generate-config.py
@@ -125,18 +125,39 @@ ADDR hex 0
 
     def run_kconfig(self, seed):
         self.write("defconfig", "CONFIG_MODULES=y\n" + seed)
+        self.conf("--defconfig=defconfig")
+        self.run_generator("check")
+        return (self.root / ".config").read_text().splitlines()
+
+    def conf(self, mode, **env):
         subprocess.run(
-            [
-                Path(os.environ["KCONFIG_CONF"]).resolve(),
-                "--defconfig=defconfig",
-                "Kconfig",
-            ],
+            [Path(os.environ["KCONFIG_CONF"]).resolve(), mode, "Kconfig"],
             cwd=self.root,
-            env=self.env,
+            env=self.env | env,
             check=True,
         )
+
+    @unittest.skipUnless("KCONFIG_CONF" in os.environ, "requires patched Kconfig")
+    def test_generated_seed(self):
+        # MIPS probes board requirements in a separate config before merging fragments.
+        self.write(
+            "Kconfig",
+            """\
+config ENABLE
+    bool "Enable feature"
+config FOLLOW
+    bool "Follow feature"
+    default ENABLE
+""",
+        )
+        self.settings(ENABLE="y")
+        self.write(".config.probe", "")
+        self.conf("--olddefconfig", KCONFIG_CONFIG=".config.probe")
+        self.assertNotIn("CONFIG_ENABLE=y", (self.root / ".config.probe").read_text())
+        self.write(".config", "")
+        self.conf("--olddefconfig", KCONFIG_CONFIG=".config")
         self.run_generator("check")
-        return (self.root / ".config").read_text().splitlines()
+        self.assertIn("CONFIG_FOLLOW=y", (self.root / ".config").read_text())
 
     @unittest.skipUnless("KCONFIG_CONF" in os.environ, "requires patched Kconfig")
     def test_choice_fallback(self):

From: "Farid Zakaria" <farid.m.zakaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 04:46:26 +0000
Message-ID: <587965.patch.0727a601651e@nixpkgs.nixlore.dev>
In-Reply-To: <587965@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965/commits/0727a601651e62f672bae990494d452df500d316
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.binfmt.relocatable.enable registers the elf_origin and
script_origin handlers from kernelPackages.binfmt-origin as bpf-backed
binfmt_misc entries. The program header type of PT_INTERP_ORIGIN is an
option until one is agreed on.

Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Claude Code (claude-fable-5-2)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../system/boot/binfmt-relocatable.nix        | 132 ++++++++++
 nixos/tests/all-tests.nix                     |   4 +
 nixos/tests/binfmt-relocatable.nix            | 243 ++++++++++++++++++
 .../linux/binfmt-origin/default.nix           |   4 +
 6 files changed, 386 insertions(+)
 create mode 100644 nixos/modules/system/boot/binfmt-relocatable.nix
 create mode 100644 nixos/tests/binfmt-relocatable.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 181f95ab017a..a1b778d06ea0 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -117,6 +117,8 @@
 
 - [boot.binfmt.registrations](#opt-boot.binfmt.registrations) accepts `recognitionType = "bpf"` for the bpf-backed binfmt_misc handlers added in Linux 7.3, loaded through [boot.binfmt.bpfHandlers](#opt-boot.binfmt.bpfHandlers).
 
+- [boot.binfmt.relocatable.enable](#opt-boot.binfmt.relocatable.enable) runs relocatable executables whose ELF loader or `#!` interpreter is given relative to the executable as `$ORIGIN/...`, in a `PT_INTERP_ORIGIN` program header or on line 2 of a script.
+
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
 
 - GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa75d68218f..67cfa11df208 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2012,6 +2012,7 @@
   ./system/activation/specialisation.nix
   ./system/activation/switchable-system.nix
   ./system/activation/top-level.nix
+  ./system/boot/binfmt-relocatable.nix
   ./system/boot/binfmt.nix
   ./system/boot/clevis-luks-askpass.nix
   ./system/boot/clevis.nix
diff --git a/nixos/modules/system/boot/binfmt-relocatable.nix b/nixos/modules/system/boot/binfmt-relocatable.nix
new file mode 100644
index 000000000000..542617cfd049
--- /dev/null
+++ b/nixos/modules/system/boot/binfmt-relocatable.nix
@@ -0,0 +1,132 @@
+{
+  config,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    types
+    ;
+
+  cfg = config.boot.binfmt.relocatable;
+  inherit (config.boot.kernelPackages) kernel;
+
+  # bpf-backed binfmt_misc handlers arrived in this kernel release.
+  minKernelVersion = "7.3";
+
+  # Program header types reserved for operating system specific semantics.
+  ptLoos = lib.fromHexString "60000000";
+  ptHios = lib.fromHexString "6fffffff";
+
+  # Struct_ops names compiled into the objects of the binfmt-origin package.
+  elfHandler = "elf_origin";
+  scriptHandler = "script_origin";
+in
+{
+  options.boot.binfmt.relocatable = {
+    enable = mkEnableOption ''
+      relocatable executables, whose ELF loader or `#!` interpreter is named
+      relative to the executable's own directory with `$ORIGIN`. This
+      registers BPF binfmt_misc handlers and requires Linux 7.3 or newer'';
+
+    elf.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to run ELF64 binaries whose loader is given as
+        `$ORIGIN/...` in a program header of type
+        {option}`boot.binfmt.relocatable.ptInterpOriginType`, next to an
+        absolute `PT_INTERP`. The binary runs as a native exec with the
+        resolved loader substituted. Where this handler is not loaded the
+        binary runs with the loader of `PT_INTERP`, or fails to run if
+        `PT_INTERP` names a path that does not exist.
+      '';
+    };
+
+    scripts.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to run scripts whose interpreter is given as `#!$ORIGIN/...`
+        on line 2, after an absolute `#!` line on line 1 (optionally behind
+        one comment token such as `--`). Where this handler is not loaded
+        the script runs with the interpreter of line 1, or fails to run if
+        line 1 names a path that does not exist.
+      '';
+    };
+
+    ptInterpOriginType = mkOption {
+      type = types.ints.between ptLoos ptHios;
+      default = lib.fromHexString "6f726967";
+      defaultText = lib.literalExpression ''lib.fromHexString "6f726967"'';
+      description = ''
+        Program header type (`p_type`) of the segment that holds a
+        relocatable `$ORIGIN/...` loader path next to an absolute
+        `PT_INTERP`. No toolchain defines this type yet, so it is chosen
+        from the OS-specific range `PT_LOOS`..`PT_HIOS`. The default spells
+        "orig" in ASCII.
+      '';
+    };
+
+    package = mkOption {
+      type = types.package;
+      default =
+        let
+          pkg = config.boot.kernelPackages.binfmt-origin or null;
+        in
+        if pkg == null then
+          throw "boot.binfmt.relocatable requires Linux ${minKernelVersion} or newer"
+        else
+          pkg.override { inherit (cfg) ptInterpOriginType; };
+      defaultText = lib.literalExpression ''
+        config.boot.kernelPackages.binfmt-origin.override {
+          inherit (config.boot.binfmt.relocatable) ptInterpOriginType;
+        }
+      '';
+      description = ''
+        Package providing `lib/bpf/elf_origin.bpf.o` and
+        `lib/bpf/script_origin.bpf.o`, built against the BTF of the running
+        kernel.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable (mkMerge [
+    {
+      assertions = [
+        {
+          assertion = lib.versionAtLeast kernel.version minKernelVersion;
+          message = "boot.binfmt.relocatable requires Linux ${minKernelVersion} or newer, but boot.kernelPackages is ${kernel.version}.";
+        }
+      ];
+
+      # Checked against the kernel's actual .config when the system is built.
+      system.requiredKernelConfig = with config.lib.kernelConfig; [
+        (isYes "BINFMT_MISC")
+        (isYes "BINFMT_MISC_BPF")
+      ];
+    }
+
+    (mkIf cfg.elf.enable {
+      boot.binfmt.bpfHandlers.${elfHandler}.object = "${cfg.package}/lib/bpf/${elfHandler}.bpf.o";
+      boot.binfmt.registrations.elf-origin = {
+        recognitionType = "bpf";
+        bpfHandler = elfHandler;
+      };
+    })
+
+    (mkIf cfg.scripts.enable {
+      boot.binfmt.bpfHandlers.${scriptHandler}.object = "${cfg.package}/lib/bpf/${scriptHandler}.bpf.o";
+      boot.binfmt.registrations.script-origin = {
+        recognitionType = "bpf";
+        bpfHandler = scriptHandler;
+      };
+    })
+  ]);
+
+  meta.maintainers = with lib.maintainers; [ fzakaria ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..59fad5637a3c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -351,6 +351,10 @@ in
     _module.args.compression = "xz";
   };
   bind = runTest ./bind.nix;
+  binfmt-relocatable = runTestOn [
+    "x86_64-linux"
+    "aarch64-linux"
+  ] ./binfmt-relocatable.nix;
   bird2 = import ./bird.nix {
     inherit (pkgs) lib;
     inherit runTest;
diff --git a/nixos/tests/binfmt-relocatable.nix b/nixos/tests/binfmt-relocatable.nix
new file mode 100644
index 000000000000..29dd084e74cc
--- /dev/null
+++ b/nixos/tests/binfmt-relocatable.nix
@@ -0,0 +1,243 @@
+# Tests boot.binfmt.relocatable: copies a binary, its loader and libc, and
+# a handful of scripts out of the store into a directory the VM then moves
+# around, and checks that each one still finds its loader or interpreter
+# through $ORIGIN, as a native exec with the expected argv.
+{ lib, pkgs, ... }:
+let
+  # Same default as boot.binfmt.relocatable.ptInterpOriginType.
+  ptInterpOriginType = lib.fromHexString "6f726967";
+
+  # Prints its argv and /proc/self/exe, one "key=value" per line.
+  showSrc = pkgs.writeText "show.c" ''
+    #include <stdio.h>
+    #include <unistd.h>
+
+    int main(int argc, char **argv) {
+      char exe[4096];
+      ssize_t n = readlink("/proc/self/exe", exe, sizeof(exe) - 1);
+
+      if (n < 0) {
+        perror("readlink");
+        return 1;
+      }
+      exe[n] = '\0';
+
+      for (int i = 0; i < argc; i++) {
+        printf("argv[%d]=%s\n", i, argv[i]);
+      }
+      printf("exe=%s\n", exe);
+      return 0;
+    }
+  '';
+
+  # Repurposes the first PT_NOTE program header as a PT_INTERP_ORIGIN
+  # header pointing at a "$ORIGIN/..." string appended to the file. The
+  # kernel and ld.so ignore unknown program header types, and losing the
+  # build-id/ABI notes does not matter for this test.
+  addInterpOrigin = pkgs.writeText "add-interp-origin.py" ''
+    import struct
+    import sys
+
+    PT_NOTE = 4
+    PF_R = 4
+    PHDR = struct.Struct("<IIQQQQQQ")
+
+    path, p_type, value = sys.argv[1], int(sys.argv[2]), sys.argv[3]
+    data = bytearray(open(path, "rb").read())
+
+    # Only little-endian ELF64 is handled, like the bpf handler.
+    assert data[:4] == b"\x7fELF" and data[4] == 2 and data[5] == 1
+
+    payload = value.encode() + b"\0"
+    offset = len(data)
+    data += payload
+
+    e_phoff = struct.unpack_from("<Q", data, 0x20)[0]
+    e_phentsize, e_phnum = struct.unpack_from("<HH", data, 0x36)
+    for i in range(e_phnum):
+        base = e_phoff + i * e_phentsize
+        if struct.unpack_from("<I", data, base)[0] != PT_NOTE:
+            continue
+        PHDR.pack_into(data, base, p_type, PF_R, offset, 0, 0, len(payload), 0, 1)
+        break
+    else:
+        sys.exit(f"{path}: no PT_NOTE program header to repurpose")
+
+    open(path, "wb").write(data)
+  '';
+
+  # The relocatable tree:
+  #   bin/show                plain store binary (the absolute fallback)
+  #   bin/origin-phdr         PT_INTERP = "/nonexistent/<ld.so>" plus
+  #                           PT_INTERP_ORIGIN = "$ORIGIN/../lib/<ld.so>"
+  #   bin/origin-compat       PT_INTERP = "<store ld.so>" plus
+  #                           PT_INTERP_ORIGIN = "$ORIGIN/../lib/<ld.so>"
+  #   bin/bad-phdr            PT_INTERP = "<store ld.so>" plus
+  #                           PT_INTERP_ORIGIN = "/nonexistent/<ld.so>"
+  #   bin/origin-interp       PT_INTERP = "$ORIGIN/../lib/<ld.so>", which
+  #                           the handler leaves alone
+  #   bin/line1               "#!$ORIGIN/origin-phdr line one", which the
+  #                           handler leaves alone
+  #   bin/line2               "#!/nonexistent/sh", then "#!$ORIGIN/..."
+  #   bin/line2-leader        "#!/nonexistent/lua", then "-- #!$ORIGIN/..."
+  #   bin/line2-compat        "#!<store show>", then "# #!$ORIGIN/..."
+  #   lib/                    the loader and libc
+  fixtures =
+    pkgs.runCommandCC "binfmt-relocatable-fixtures"
+      {
+        nativeBuildInputs = [
+          pkgs.patchelf
+          pkgs.python3
+        ];
+      }
+      ''
+        mkdir -p $out/bin $out/lib
+        ldso=$(cat $NIX_CC/nix-support/dynamic-linker)
+        ldname=$(basename "$ldso")
+
+        # The loader and libc move along with the binaries.
+        cp "$ldso" "$(dirname "$ldso")/libc.so.6" $out/lib/
+        chmod u+w $out/lib/*
+
+        $CC -o show ${showSrc}
+        install -m755 show $out/bin/show
+
+        # Loader named in PT_INTERP_ORIGIN; PT_INTERP cannot work here.
+        install -m755 show $out/bin/origin-phdr
+        patchelf --set-interpreter "/nonexistent/$ldname" \
+          --set-rpath "\$ORIGIN/../lib" $out/bin/origin-phdr
+        python3 ${addInterpOrigin} $out/bin/origin-phdr \
+          ${toString ptInterpOriginType} "\$ORIGIN/../lib/$ldname"
+
+        # Loader named in PT_INTERP_ORIGIN; PT_INTERP works on its own.
+        install -m755 show $out/bin/origin-compat
+        patchelf --set-rpath "\$ORIGIN/../lib" $out/bin/origin-compat
+        python3 ${addInterpOrigin} $out/bin/origin-compat \
+          ${toString ptInterpOriginType} "\$ORIGIN/../lib/$ldname"
+
+        # PT_INTERP_ORIGIN that does not start with "$ORIGIN/".
+        install -m755 show $out/bin/bad-phdr
+        patchelf --set-rpath "\$ORIGIN/../lib" $out/bin/bad-phdr
+        python3 ${addInterpOrigin} $out/bin/bad-phdr \
+          ${toString ptInterpOriginType} "/nonexistent/$ldname"
+
+        # "$ORIGIN/" in PT_INTERP itself, without a PT_INTERP_ORIGIN.
+        install -m755 show $out/bin/origin-interp
+        patchelf --set-interpreter "\$ORIGIN/../lib/$ldname" \
+          --set-rpath "\$ORIGIN/../lib" $out/bin/origin-interp
+
+        printf '#!$ORIGIN/origin-phdr line one\n' > $out/bin/line1
+        printf '#!/nonexistent/sh\n#!$ORIGIN/origin-phdr two\n' > $out/bin/line2
+        printf '#!/nonexistent/lua\n-- #!$ORIGIN/origin-phdr\n' > $out/bin/line2-leader
+        printf '#!%s\n# #!$ORIGIN/origin-phdr compat \n' "$out/bin/show" > $out/bin/line2-compat
+        chmod 755 $out/bin/line*
+      '';
+in
+{
+  name = "binfmt-relocatable";
+  meta.maintainers = with lib.maintainers; [ fzakaria ];
+
+  nodes.machine = {
+    boot.kernelPackages = pkgs.linuxPackages_latest;
+    boot.binfmt.relocatable.enable = true;
+    system.extraDependencies = [ fixtures ];
+  };
+
+  testScript = ''
+    def show(cmd):
+        """Run cmd and parse the key=value lines printed by show.c."""
+        result: dict[str, str] = {}
+        for line in machine.succeed(cmd).splitlines():
+            key, _, value = line.partition("=")
+            result[key] = value
+        return result
+
+    machine.wait_for_unit("systemd-binfmt.service")
+
+    with subtest("handlers are registered as bpf entries"):
+        for entry, handler in [("elf-origin", "elf_origin"), ("script-origin", "script_origin")]:
+            status = machine.succeed(f"cat /proc/sys/fs/binfmt_misc/{entry}")
+            assert "enabled" in status, status
+            assert f"bpf {handler}" in status, status
+
+    # Copy the tree out of the store and move it, so nothing can be found
+    # through a store path or the directory it was first created in.
+    machine.succeed(
+        "cp -r ${fixtures} /tmp/build",
+        "chmod -R u+w /tmp/build",
+        "mv /tmp/build /tmp/moved",
+    )
+    root = "/tmp/moved/bin"
+
+    with subtest("ordinary binaries and scripts are untouched"):
+        machine.succeed("true", "${pkgs.runtimeShell} -c true")
+        r = show("${fixtures}/bin/show a")
+        assert r["exe"] == "${fixtures}/bin/show", r
+
+    with subtest("PT_INTERP_ORIGIN runs as a native exec"):
+        r = show(f"{root}/origin-phdr a b")
+        assert r["argv[0]"] == f"{root}/origin-phdr", r
+        assert r["argv[1]"] == "a" and r["argv[2]"] == "b", r
+        assert r["exe"] == f"{root}/origin-phdr", r
+
+    with subtest("PT_INTERP_ORIGIN is resolved against the binary, not the working directory"):
+        r = show("cd /tmp/moved && ./bin/origin-phdr x")
+        assert r["argv[0]"] == "./bin/origin-phdr", r
+        assert r["exe"] == f"{root}/origin-phdr", r
+
+    with subtest("the absolute PT_INTERP takes over without the handler"):
+        r = show(f"{root}/origin-compat")
+        assert r["exe"] == f"{root}/origin-compat", r
+
+        machine.succeed("echo 0 > /proc/sys/fs/binfmt_misc/elf-origin")
+        r = show(f"{root}/origin-compat")
+        assert r["exe"] == f"{root}/origin-compat", r
+        machine.fail(f"{root}/origin-phdr")
+        machine.succeed("echo 1 > /proc/sys/fs/binfmt_misc/elf-origin")
+
+    with subtest("PT_INTERP_ORIGIN without $ORIGIN fails the exec"):
+        status, output = machine.execute(f"{root}/bad-phdr 2>&1")
+        assert status != 0, output
+        assert "corrupted shared library" in output, output
+
+        # The absolute PT_INTERP of the same binary works, so the handler
+        # is what refused it.
+        machine.succeed("echo 0 > /proc/sys/fs/binfmt_misc/elf-origin")
+        machine.succeed(f"{root}/bad-phdr")
+        machine.succeed("echo 1 > /proc/sys/fs/binfmt_misc/elf-origin")
+
+    with subtest("$ORIGIN in PT_INTERP is not expanded"):
+        machine.fail(f"{root}/origin-interp")
+
+    with subtest("#!$ORIGIN on line 1 is not expanded"):
+        machine.fail(f"{root}/line1 arg")
+
+    with subtest("#!$ORIGIN on line 2, with an argument"):
+        r = show(f"{root}/line2 arg")
+        assert r["argv[0]"] == f"{root}/origin-phdr", r
+        assert r["argv[1]"] == "two", r
+        assert r["argv[2]"] == f"{root}/line2", r
+        assert r["argv[3]"] == "arg", r
+
+    with subtest("#!$ORIGIN on line 2 behind a comment token"):
+        r = show(f"{root}/line2-leader")
+        assert r["argv[0]"] == f"{root}/origin-phdr", r
+        assert r["argv[1]"] == f"{root}/line2-leader", r
+
+    with subtest("line 2 is preferred, and line 1 takes over without the handler"):
+        r = show(f"{root}/line2-compat")
+        assert r["argv[0]"] == f"{root}/origin-phdr", r
+        assert r["argv[1]"] == "compat", r
+
+        machine.succeed("echo 0 > /proc/sys/fs/binfmt_misc/script-origin")
+        r = show(f"{root}/line2-compat")
+        assert r["exe"] == "${fixtures}/bin/show", r
+        assert r["argv[1]"] == f"{root}/line2-compat", r
+        machine.succeed("echo 1 > /proc/sys/fs/binfmt_misc/script-origin")
+
+    with subtest("handlers survive a restart of systemd-binfmt"):
+        machine.succeed("systemctl restart systemd-binfmt.service")
+        r = show(f"{root}/origin-phdr")
+        assert r["exe"] == f"{root}/origin-phdr", r
+  '';
+}
diff --git a/pkgs/os-specific/linux/binfmt-origin/default.nix b/pkgs/os-specific/linux/binfmt-origin/default.nix
index 9637955eae64..eea516451264 100644
--- a/pkgs/os-specific/linux/binfmt-origin/default.nix
+++ b/pkgs/os-specific/linux/binfmt-origin/default.nix
@@ -5,6 +5,7 @@
   ebpf-headers,
   libbpf,
   llvmPackages,
+  nixosTests,
   # Program header type that carries a relocatable "$ORIGIN/..." loader
   # path next to an absolute PT_INTERP. It is not standardised, so it is
   # chosen from the OS-specific range PT_LOOS..PT_HIOS. Defaults to ASCII
@@ -72,6 +73,9 @@ stdenvNoCC.mkDerivation {
 
   passthru = {
     inherit ptInterpOriginType;
+    tests = {
+      inherit (nixosTests) binfmt-relocatable;
+    };
   };
 
   meta = {

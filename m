From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardened: option to use hardened-malloc systemwide
Date: Sun, 21 Apr 2019 11:23:32 +0000
Message-ID: <59955.patch.615fd732e931@nixpkgs.nixlore.dev>
In-Reply-To: <59955@nixpkgs.nixlore.dev>
References: <59955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59955/commits/615fd732e93144496a6aa47c534526b170bd8bd4
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not enabled by the hardened profile for now, needs a bit of testing.
---
 nixos/modules/security/misc.nix | 32 +++++++++++++++++++++++++++++++-
 nixos/tests/hardened.nix        | 28 ++++++++++++++++++++++++++++
 2 files changed, 59 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/misc.nix b/nixos/modules/security/misc.nix
index 4506a67487d4..773c6d2f29ea 100644
--- a/nixos/modules/security/misc.nix
+++ b/nixos/modules/security/misc.nix
@@ -1,4 +1,4 @@
-{ config, lib, ... }:
+{ config, lib, pkgs, ... }:
 
 with lib;
 
@@ -56,6 +56,32 @@ with lib;
       '';
     };
 
+    security.hardenMemoryAllocation = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to use a hardened memory allocator instead of the default
+        libc allocator system wide.  Only works for libcs that support runtime
+        replacements (e.g., glibc) and executables that respect the
+        <literal>LD_PRELOAD</literal> environment variable.  Changing this option
+        will not take effect for the current session.
+        </para>
+
+        <para>
+        The hardened allocator is designed to mitigate heap corruption
+        vulnerabilities, such as those caused by use-after-free bugs.
+        </para>
+
+        <para>
+        Enabling this option may require increasing the
+        <literal>vm.max_map_count</literal> sysctl to accommodate
+        the additional guard page mappings.
+        </para>
+
+        <para>
+      '';
+    };
+
     security.virtualization.flushL1DataCache = mkOption {
       type = types.nullOr (types.enum [ "never" "cond" "always" ]);
       default = null;
@@ -121,5 +147,9 @@ with lib;
     (mkIf (config.security.virtualization.flushL1DataCache != null) {
       boot.kernelParams = [ "kvm-intel.vmentry_l1d_flush=${config.security.virtualization.flushL1DataCache}" ];
     })
+
+    (mkIf (config.security.hardenMemoryAllocation) {
+      environment.variables.LD_PRELOAD = "${pkgs.graphene-hardened-malloc}/lib/libhardened_malloc.so";
+    })
   ];
 }
diff --git a/nixos/tests/hardened.nix b/nixos/tests/hardened.nix
index 07bd10963bab..c0e6bd788f3b 100644
--- a/nixos/tests/hardened.nix
+++ b/nixos/tests/hardened.nix
@@ -24,9 +24,24 @@ import ./make-test.nix ({ pkgs, ...} : {
       };
       boot.extraModulePackages = [ config.boot.kernelPackages.wireguard ];
       boot.kernelModules = [ "wireguard" ];
+      security.hardenMemoryAllocation = true;
     };
 
   testScript =
+    let
+      hardened-malloc-tests = pkgs.stdenv.mkDerivation rec {
+        name = "hardened-malloc-tests-${pkgs.graphene-hardened-malloc.version}";
+        src = pkgs.graphene-hardened-malloc.src;
+        buildPhase = ''
+          cd test/simple-memory-corruption
+          make -j4
+        '';
+
+        installPhase = ''
+          find . -type f -executable -exec install -Dt $out/bin '{}' +
+        '';
+      };
+    in
     ''
       $machine->waitForUnit("multi-user.target");
 
@@ -83,5 +98,18 @@ import ./make-test.nix ({ pkgs, ...} : {
         $machine->fail("systemctl hibernate");
         $machine->fail("systemctl kexec");
       };
+
+      # Test hardened memory allocator
+      sub runMallocTestProg {
+          my ($progName, $errorText) = @_;
+          my $text = "fatal allocator error: " . $errorText;
+          $machine->fail("${hardened-malloc-tests}/bin/" . $progName) =~ $text;
+      };
+
+      subtest "hardenedmalloc", sub {
+        runMallocTestProg("double_free_large", "invalid free");
+        runMallocTestProg("unaligned_free_small", "invalid unaligned free");
+        runMallocTestProg("write_after_free_small", "detected write after free");
+      };
     '';
 })

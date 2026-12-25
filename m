From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iso-flags-png-320x240: migrate override wrapper to by-name
Date: Fri, 25 Dec 2026 15:54:30 +0000
Message-ID: <607272.patch.ac450a7d02ed@nixpkgs.nixlore.dev>
In-Reply-To: <607272@nixpkgs.nixlore.dev>
References: <607272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607272/commits/ac450a7d02ed6511e5dfa583e77d166a5b0990aa
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/iso-flags-png-320x240/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                   |  9 ---------
 2 files changed, 12 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/is/iso-flags-png-320x240/package.nix

diff --git a/pkgs/by-name/is/iso-flags-png-320x240/package.nix b/pkgs/by-name/is/iso-flags-png-320x240/package.nix
new file mode 100644
index 000000000000..301cb5cd225b
--- /dev/null
+++ b/pkgs/by-name/is/iso-flags-png-320x240/package.nix
@@ -0,0 +1,12 @@
+{
+  iso-flags,
+}:
+
+iso-flags.overrideAttrs (oldAttrs: {
+  buildFlags = [ "png-country-320x240-fancy" ];
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share && mv build/png-country-4x2-fancy/res-320x240 $out/share/iso-flags-png
+    runHook postInstall
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb15c69780ec..552328222431 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5345,15 +5345,6 @@ with pkgs;
 
   ios-cross-compile = callPackage ../development/compilers/ios-cross-compile/9.2.nix { };
 
-  iso-flags-png-320x240 = iso-flags.overrideAttrs (oldAttrs: {
-    buildFlags = [ "png-country-320x240-fancy" ];
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/share && mv build/png-country-4x2-fancy/res-320x240 $out/share/iso-flags-png
-      runHook postInstall
-    '';
-  });
-
   itgmaniaPackages = recurseIntoAttrs (callPackage ../by-name/it/itgmania/packages.nix { });
 
   itk_5_2 = callPackage ../development/libraries/itk/5.2.x.nix {

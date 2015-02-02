From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add sauce-connect, sauce labs secure tunnel
Date: Mon, 02 Feb 2015 13:53:33 +0000
Message-ID: <6100.patch.f6f3d354093d@nixpkgs.nixlore.dev>
In-Reply-To: <6100@nixpkgs.nixlore.dev>
References: <6100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6100/commits/f6f3d354093db2ce5122911863cb45064938b040
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/sauce-connect/default.nix           | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/tools/sauce-connect/default.nix

diff --git a/pkgs/development/tools/sauce-connect/default.nix b/pkgs/development/tools/sauce-connect/default.nix
new file mode 100644
index 000000000000..e41b45dff68f
--- /dev/null
+++ b/pkgs/development/tools/sauce-connect/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, lib, fetchurl, zlib }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+  name = "sauce-connect-${version}";
+  version = "4.3.6";
+
+  src = fetchurl (
+    if stdenv.system == "x86_64-linux" then {
+      url = "https://saucelabs.com/downloads/sc-${version}-linux.tar.gz";
+      sha1 = "0d7d2dc12766ac137e62a3e4dad3025b590f9782";
+    } else {
+      url = "https://saucelabs.com/downloads/sc-${version}-linux32.tar.gz";
+      sha1 = "ee2c3002eae3b29df801a2ac1db77bb5f1c97bcc";
+    }
+  );
+
+  patchPhase = ''
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath "$out/lib:${makeLibraryPath [zlib]}" \
+      bin/sc
+  '';
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r * $out
+  '';
+
+  dontStrip = true;
+
+  meta = {
+    description = "A secure tunneling app for executing tests securely when testing behind firewalls";
+    license = "unfree";
+    homepage = https://docs.saucelabs.com/reference/sauce-connect/;
+    maintainers = with maintainers; [offline];
+    platforms = with platforms; platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1825f32f60ae..df31657cb24c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4887,6 +4887,8 @@ let
 
   saleae-logic = callPackage ../development/tools/misc/saleae-logic { };
 
+  sauce-connect = callPackage ../development/tools/sauce-connect { };
+
   # couldn't find the source yet
   seleniumRCBin = callPackage ../development/tools/selenium/remote-control {
     jre = jdk;

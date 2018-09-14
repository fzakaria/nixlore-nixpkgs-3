From: "geistesk" <github.jyf300hj@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] walabot-sdk: init at 1.0.34
Date: Fri, 14 Sep 2018 16:00:25 +0000
Message-ID: <46654.patch.9d3044993963@nixpkgs.nixlore.dev>
In-Reply-To: <46654@nixpkgs.nixlore.dev>
References: <46654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46654/commits/9d30449939634d163d164aceb8423340d596e4f9
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/walabot-sdk/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/walabot-sdk/default.nix

diff --git a/pkgs/development/libraries/walabot-sdk/default.nix b/pkgs/development/libraries/walabot-sdk/default.nix
new file mode 100644
index 000000000000..4ef67705118d
--- /dev/null
+++ b/pkgs/development/libraries/walabot-sdk/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, dpkg }:
+
+stdenv.mkDerivation rec {
+  name = "walabot-sdk-${version}";
+  version = "1.0.34";
+
+  src = fetchurl {
+    url = "https://s3.eu-central-1.amazonaws.com/walabot/WalabotInstaller/Latest/walabot_maker_${version}_linux_x64.deb";
+    sha256 = "08zab14z6f4i9161b3il1v4888lds9xfh48b9a2hd1n8wg7s44wh";
+  };
+
+  sourceRoot = ".";
+  unpackCmd = "${dpkg}/bin/dpkg -x \"$src\" .";
+
+  buildPhase = ":"; # nothing to build
+
+  installPhase = ''
+    mkdir $out
+    cp -r usr/{include,lib} var $out/
+  '';
+
+  preFixup = let
+    libPath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc.lib ];
+  in ''
+    patchelf --set-rpath "${libPath}" $out/lib/libWalabotAPI.so
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://walabot.com/;
+    description = "Library for the Walabot";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.geistesk ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e72c4fc7470a..8c60d3e7e2af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12425,6 +12425,8 @@ with pkgs;
     stdenv = overrideCC stdenv gcc6; # upstream code incompatible with gcc7
   };
 
+  walabot-sdk = callPackage ../development/libraries/walabot-sdk { };
+
   wavpack = callPackage ../development/libraries/wavpack { };
 
   wayland = callPackage ../development/libraries/wayland { };

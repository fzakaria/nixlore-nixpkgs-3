From: "Matthew O'Gorman" <mog@rldn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitro_luks: init at 1.0.1
Date: Wed, 26 Jun 2019 05:37:19 +0000
Message-ID: <63800.patch.b6ed75ef3f0d@nixpkgs.nixlore.dev>
In-Reply-To: <63800@nixpkgs.nixlore.dev>
References: <63800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63800/commits/b6ed75ef3f0d46926f977965272bd347b0f2e1e2
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix      |  5 ++++
 pkgs/tools/security/libnitrokey/default.nix | 33 +++++++++++++++++++++
 pkgs/tools/security/nitro_luks/default.nix  | 33 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 4 files changed, 73 insertions(+)
 create mode 100644 pkgs/tools/security/libnitrokey/default.nix
 create mode 100644 pkgs/tools/security/nitro_luks/default.nix

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index b5c8d5241a3d..43b048178110 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -389,6 +389,11 @@ let
 
     ${if (luks.yubikeySupport && (yubikey != null)) || (luks.gpgSupport && (gpgCard != null)) then ''
     open_with_hardware
+    '' else ${if (luks.nitrokeySupport) then ''
+       ${nitro_luks} > ${keyFile}
+       if [$? -eq 1]; then
+         open_normally
+       fi
     '' else ''
     open_normally
     ''}
diff --git a/pkgs/tools/security/libnitrokey/default.nix b/pkgs/tools/security/libnitrokey/default.nix
new file mode 100644
index 000000000000..139813083534
--- /dev/null
+++ b/pkgs/tools/security/libnitrokey/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, makeWrapper, cmake, fetchFromGitHub, hidapi, libusb1, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "libnitrokey-${version}";
+  version = "3.5";
+
+  src = fetchFromGitHub {
+    owner = "Nitrokey";
+    repo = "libnitrokey";
+    rev = "v${version}";
+    sha256 = "1is7ncb19n2hf42vrklnyl1xg1gz2varnkbb16cac4bjjbsn3840";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [
+    hidapi
+    libusb1
+  ];
+  nativeBuildInputs = [
+    cmake
+    pkgconfig
+    makeWrapper
+  ];
+  cmakeFlags = "-DCMAKE_BUILD_TYPE=Release";
+
+  meta = with stdenv.lib; {
+    description      = "Communicate with Nitrokey devices in a clean and easy manner";
+    homepage         = https://github.com/Nitrokey/libnitrokey;
+    repositories.git = https://github.com/Nitrokey/libnitrokey.git;
+    license          = licenses.gpl3;
+    maintainers      = with maintainers; [ mog ];
+  };
+}
diff --git a/pkgs/tools/security/nitro_luks/default.nix b/pkgs/tools/security/nitro_luks/default.nix
new file mode 100644
index 000000000000..90109cac6787
--- /dev/null
+++ b/pkgs/tools/security/nitro_luks/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, makeWrapper, fetchFromGitHub, libnitrokey, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  name = "nitro_luks-${version}";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "mogorman";
+    repo = "nitroluks";
+    rev = "${version}";
+    sha256 ="0s5kgxadyv116iacbagnsp60mnizdavfysm5agqbms0nm7rmzlw9";
+  };
+
+  buildInputs = [
+    libnitrokey
+  ];
+
+  nativeBuildInputs = [
+    pkgconfig
+    makeWrapper
+  ];
+
+  installPhase = ''
+    install -D -m 0755 nitro_luks $out/bin/nitro_luks
+  '';
+
+  meta = with stdenv.lib; {
+    description      = "Use nitrokey to unlock your luks drive on boot";
+    homepage         = https://github.com/mogorman/nitroluks;
+    license          = licenses.gpl3;
+    maintainers      = with maintainers; [ mog ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b5bac38d3de..d9b7d2b8f944 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24211,6 +24211,8 @@ in
 
   xrq = callPackage ../applications/misc/xrq { };
 
+  libnitrokey = callPackage ../tools/security/libnitrokey { };
+  nitro_luks = callPackage ../tools/security/nitro_luks { };
   nitrokey-app = libsForQt5.callPackage ../tools/security/nitrokey-app { };
   nitrokey-udev-rules = callPackage ../tools/security/nitrokey-app/udev-rules.nix { };
 

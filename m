From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbdk-n: init at unstable-2019-03-14
Date: Sun, 19 May 2019 13:27:46 +0000
Message-ID: <61709.patch.9e1eb63dad59@nixpkgs.nixlore.dev>
In-Reply-To: <61709@nixpkgs.nixlore.dev>
References: <61709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61709/commits/9e1eb63dad59529df23330de637905f455755a4d
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gbdk-n/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/libraries/gbdk-n/default.nix

diff --git a/pkgs/development/libraries/gbdk-n/default.nix b/pkgs/development/libraries/gbdk-n/default.nix
new file mode 100644
index 000000000000..032c8ef4fdcc
--- /dev/null
+++ b/pkgs/development/libraries/gbdk-n/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, fetchFromGitHub, automake, sdcc }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  pname = "gbdk-n";
+  version = "unstable-2019-03-14";
+
+  src = fetchFromGitHub {
+    owner = "andreasjhkarlsson";
+    repo = "gbdk-n";
+    rev = "e7353c42ea6973ffdea1a10bbaadc3c516dd7d98";
+    sha256 = "1dk8lg9ghvws904723gf8rgigf2w00v38vnq26l5ikg240v3r7vg";
+  };
+
+  nativeBuildInputs = [ automake ];
+  buildInputs = [ sdcc ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib,obj,include}
+    cp bin/*.sh $out/bin
+    cp lib/* $out/lib
+    cp obj/* $out/obj
+    cp -r include/* $out/include
+
+    runHook postInstall
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    make examples
+  '';
+  
+  meta = {
+    description = "GBDK is an SDK for gameboy platform";
+    longDescription = ''
+      The Gameboy Development Kit (GBDK) is an SDK for developing applications/games for the gameboy platform.
+    '';
+    homepage = "https://github.com/andreasjhkarlsson/gbdk-n";
+    license = "unknown";
+    maintainers = with maintainers; [ genesis ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ea68589358b..5b8173837031 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3066,6 +3066,8 @@ in
 
   garmintools = callPackage ../development/libraries/garmintools {};
 
+  gbdk-n = callPackage ../development/libraries/gbdk-n {};
+
   gauge = callPackage ../development/tools/gauge { };
 
   gawk = callPackage ../tools/text/gawk {

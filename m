From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] decklink-sdk: Add derivation
Date: Wed, 24 Sep 2014 06:13:36 +0000
Message-ID: <4248.patch.7b637542452a@nixpkgs.nixlore.dev>
In-Reply-To: <4248@nixpkgs.nixlore.dev>
References: <4248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4248/commits/7b637542452a21f49760c9a4d2a6d4ea3a357272
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/decklink-sdk/default.nix        | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/decklink-sdk/default.nix

diff --git a/pkgs/development/libraries/decklink-sdk/default.nix b/pkgs/development/libraries/decklink-sdk/default.nix
new file mode 100644
index 000000000000..8e0bc931ea2d
--- /dev/null
+++ b/pkgs/development/libraries/decklink-sdk/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, unzip }:
+
+stdenv.mkDerivation rec {
+  name = "decklink-sdk-${version}";
+  version = "10.1.4";
+
+  src = fetchurl {
+    url = "http://software.blackmagicdesign.com/SDK/Blackmagic_DeckLink_SDK_${version}.zip";
+    sha256 = "0wzz4jxm5kb3i83piwih8lg7x20img7f3hm1zvzhjf2g8mx53m35";
+  };
+
+  buildInputs = [ unzip ];
+
+  installPhase = ''
+    mkdir -p $out/{Linux,Mac,Win}
+    for i in Linux Mac Win; do
+      cp -a $i/include $out/$i
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.blackmagicdesign.com/support;
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ wkennington ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index baf9d2cfe4cc..d30ccb4d6e30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -963,6 +963,8 @@ let
 
   ddrescue = callPackage ../tools/system/ddrescue { };
 
+  decklink-sdk = callPackage ../development/libraries/decklink-sdk { };
+
   deluge = pythonPackages.deluge;
 
   desktop_file_utils = callPackage ../tools/misc/desktop-file-utils { };

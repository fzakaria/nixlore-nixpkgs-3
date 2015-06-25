From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] groonga-normalizer-mysql: Add package
Date: Thu, 25 Jun 2015 01:03:17 +0000
Message-ID: <8494.patch.57d75a9af7e1@nixpkgs.nixlore.dev>
In-Reply-To: <8494@nixpkgs.nixlore.dev>
References: <8494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8494/commits/57d75a9af7e138bd4474fb0065f5271196c4368c
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../groonga-normalizer-mysql/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/groonga-normalizer-mysql/default.nix

diff --git a/pkgs/development/libraries/groonga-normalizer-mysql/default.nix b/pkgs/development/libraries/groonga-normalizer-mysql/default.nix
new file mode 100644
index 000000000000..ad62aedc0f81
--- /dev/null
+++ b/pkgs/development/libraries/groonga-normalizer-mysql/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, libgroonga }:
+
+stdenv.mkDerivation rec {
+  name = "groonga-normalizer-mysql-${version}";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "groonga";
+    repo = "groonga-normalizer-mysql";
+    rev = "v${version}";
+    sha256 = "1s7yzggp25jajl8i28da2bz0nys90llwg5gvpyhsdqv3w3n1dysy";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+  buildInputs = [ libgroonga ];
+
+  preConfigure = ''
+    export GROONGA_PLUGINS_DIR="$out/lib/groonga/plugins"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/groonga/groonga-normalizer-mysql;
+    description = "provides MySQL compatible normalizers and a custom normalizers to Groonga";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ wkennington ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d2a674f461e..0ede147d5446 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1714,6 +1714,8 @@ let
   groonga = callPackage ../servers/search/groonga { };
   libgroonga = groonga.dev;
 
+  groonga-normalizer-mysql = callPackage ../development/libraries/groonga-normalizer-mysql { };
+
   grub = callPackage_i686 ../tools/misc/grub {
     buggyBiosCDSupport = config.grub.buggyBiosCDSupport or true;
     automake = automake112x; # fails with 13 and 14

From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wikicurses: init at 1.3
Date: Wed, 13 Jul 2016 11:49:24 +0000
Message-ID: <16916.patch.4da8fc6f364d@nixpkgs.nixlore.dev>
In-Reply-To: <16916@nixpkgs.nixlore.dev>
References: <16916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16916/commits/4da8fc6f364d0d5d4877586f028fad2b5691198c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wikicurses/default.nix | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/misc/wikicurses/default.nix

diff --git a/pkgs/applications/misc/wikicurses/default.nix b/pkgs/applications/misc/wikicurses/default.nix
new file mode 100644
index 000000000000..71ed1fcad8e4
--- /dev/null
+++ b/pkgs/applications/misc/wikicurses/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, buildPythonApplication, python3, pythonPackages }:
+
+buildPythonApplication rec {
+  version = "1.3";
+  name = "wikicurses-${version}";
+
+  src = fetchurl {
+    url = "http://github.com/ids1024/wikicurses/archive/v${version}.tar.gz";
+    sha256 = "1yxgafk1sczg1xi2p6nhrvr3hchp7ydw98n48lp3qzwnryn1kxv8";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [ urwid beautifulsoup lxml ];
+
+  meta = {
+    description = "A simple curses interface for MediaWiki sites such as Wikipedia";
+    homepage = "https://github.com/ids1024/wikicurses/";
+    license = stdenv.lib.licenses.mit; # not sure here
+    platforms = stdenv.lib.platforms.unix;
+  };
+
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d848de8a6d8..aaf75a17e78b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17222,6 +17222,8 @@ in
 
   webfs = callPackage ../servers/http/webfs { };
 
+  wikicurses = callPackages ../applications/misc/wikicurses { };
+
   wineMinimal = callPackage ../misc/emulators/wine {
     wineRelease = config.wine.release or "stable";
     wineBuild = config.wine.build or "wine32";

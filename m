From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] udiskie: 1.4.8 -> 1.5.1
Date: Wed, 07 Sep 2016 14:10:45 +0000
Message-ID: <18396.patch.b67db150c8bf@nixpkgs.nixlore.dev>
In-Reply-To: <18396@nixpkgs.nixlore.dev>
References: <18396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18396/commits/b67db150c8bf642d359b79c5507da0b26025c028
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch to `fetchFromGitHub` and do minor formatting.
---
 pkgs/top-level/python-packages.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 048dfb385fa4..b446708824d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -27121,13 +27121,15 @@ in modules // {
     };
   };
 
-  udiskie = buildPythonPackage rec {
-    version = "1.4.8";
+  udiskie = buildPythonApplication rec {
+    version = "1.5.1";
     name = "udiskie-${version}";
 
-    src = pkgs.fetchurl {
-      url = "https://github.com/coldfix/udiskie/archive/${version}.tar.gz";
-      sha256 = "0fj1kh6pmwyyy54ybc5fa625lhrxzhzmfx1nwz2lym5cpm4b21fl";
+    src = pkgs.fetchFromGitHub {
+      owner = "coldfix";
+      repo = "udiskie";
+      rev = version;
+      sha256 = "01x5fvllb262x6r3547l23z7p6hr7ddz034bkhmj2cqmf83sxwxd";
     };
 
     preConfigure = ''
@@ -27140,7 +27142,10 @@ in modules // {
       pkgs.wrapGAppsHook
     ];
 
-    propagatedBuildInputs = with self; [ pkgs.gobjectIntrospection pkgs.gtk3 pyyaml pygobject3 pkgs.libnotify pkgs.udisks2 pkgs.gettext self.docopt ];
+    propagatedBuildInputs = with self; [
+      pkgs.gobjectIntrospection pkgs.gtk3 pyyaml pygobject3
+      pkgs.libnotify pkgs.udisks2 pkgs.gettext self.docopt
+    ];
 
     postBuild = "make -C doc";
 

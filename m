From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwb: switch to a maintained fork portix stopped developing and maintaining dwb
Date: Mon, 15 Dec 2014 14:58:44 +0000
Message-ID: <5343.patch.25ed904573f7@nixpkgs.nixlore.dev>
In-Reply-To: <5343@nixpkgs.nixlore.dev>
References: <5343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5343/commits/25ed904573f7e597a5b6947d4e8728a0310c2f90
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/dwb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/dwb/default.nix b/pkgs/applications/networking/browsers/dwb/default.nix
index 73f8be7d93dc..f4b36d5e7567 100644
--- a/pkgs/applications/networking/browsers/dwb/default.nix
+++ b/pkgs/applications/networking/browsers/dwb/default.nix
@@ -2,12 +2,12 @@
   m4, glib_networking, gsettings_desktop_schemas, dconf }:
 
 stdenv.mkDerivation {
-  name = "dwb-2014-09-20";
+  name = "dwb-2014-12-15";
 
   src = fetchgit {
-    url = "https://bitbucket.org/portix/dwb.git";
-    rev = "6a0e483533021157fa83ce7533c1b25c71254f00";
-    sha256 = "0l8ryz4aqcw6ax6w7y22yl9bh8fs3gxnlppbas1jq7q7hjk1qs31";
+    url = "https://bitbucket.org/0mark/dwb_collect";
+    rev = "b94785470b11a0b6b52eecfc3bae276796b83a0d";
+    sha256 = "09xbifj223mflj62rfhi6q7cvnkpkzkwyyqhkm8w067pdscdhyvs";
   };
 
   buildInputs = [ pkgconfig makeWrapper gsettings_desktop_schemas libsoup webkitgtk2 gtk2 gnutls json_c m4 ];

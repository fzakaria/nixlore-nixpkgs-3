From: "Artyom Shalkhakov" <artyom.shalkhakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] gnustep: fix gworkspace
Date: Wed, 06 Jul 2016 20:14:02 +0000
Message-ID: <16762.patch.cf79db354987@nixpkgs.nixlore.dev>
In-Reply-To: <16762@nixpkgs.nixlore.dev>
References: <16762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16762/commits/cf79db354987dba564c96d8f7ee1c360e54ca0cb
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor fix: just to make GWorkspace buildable as it is.
---
 pkgs/applications/misc/gworkspace/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/gworkspace/default.nix b/pkgs/applications/misc/gworkspace/default.nix
index 2081e1540a0b..f041bd6d6b79 100644
--- a/pkgs/applications/misc/gworkspace/default.nix
+++ b/pkgs/applications/misc/gworkspace/default.nix
@@ -15,10 +15,11 @@ stdenv.mkDerivation {
   };
   # additional dependencies:
   # - PDFKit framework from http://gap.nongnu.org/
+  # - TODO: to --enable-gwmetadata, need libDBKit as well as sqlite!
   GNUSTEP_MAKEFILES = "${gnustep_make}/share/GNUstep/Makefiles";
-  buildInputs = [ gnustep_back gnustep_base gnustep_make gnustep_gui sqlite system_preferences ];
-  propagatedBuildInputs = [ gnustep_back gnustep_base gnustep_gui sqlite system_preferences ];
-  configureFlags = [ "--enable-gwmetadata" "--with-inotify" ];
+  buildInputs = [ gnustep_back gnustep_base gnustep_make gnustep_gui system_preferences ];
+  propagatedBuildInputs = [ gnustep_back gnustep_base gnustep_gui system_preferences ];
+  configureFlags = [ "--with-inotify" ];
   meta = {
     description = "GWorkspace is a workspace manager for GNUstep";
 

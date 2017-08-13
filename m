From: "Michael Peyton Jones" <michaelpj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Nixpkgs config: report an error if potential config files are not files
Date: Sun, 13 Aug 2017 16:14:48 +0000
Message-ID: <28240.patch.b9ea5973ed9e@nixpkgs.nixlore.dev>
In-Reply-To: <28240@nixpkgs.nixlore.dev>
References: <28240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28240/commits/b9ea5973ed9eb7485e806a418b3efee0a7e655a5
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/impure.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index c0cf8fb09113..e07852cd9d32 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -27,13 +27,23 @@ in
 , # Fallback: The contents of the configuration file found at $NIXPKGS_CONFIG or
   # $HOME/.config/nixpkgs/config.nix.
   config ? let
+      isDir = path: pathExists (path + "/.");
       configFile = getEnv "NIXPKGS_CONFIG";
       configFile2 = homeDir + "/.config/nixpkgs/config.nix";
       configFile3 = homeDir + "/.nixpkgs/config.nix"; # obsolete
     in
-      if configFile != "" && pathExists configFile then import configFile
-      else if homeDir != "" && pathExists configFile2 then import configFile2
-      else if homeDir != "" && pathExists configFile3 then import configFile3
+      if configFile != "" && pathExists configFile then
+        if isDir configFile then 
+          throw (configFile + " must be a file")
+        else import configFile
+      else if configFile2 != "" && pathExists configFile2 then
+        if isDir configFile2 then 
+          throw (configFile2 + " must be a file")
+        else import configFile2
+      else if configFile3 != "" && pathExists configFile3 then 
+        if isDir configFile3 then
+          throw (configFile3 + " must be a file")
+        else import configFile3
       else {}
 
 , # Overlays are used to extend Nixpkgs collection with additional

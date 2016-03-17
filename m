From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/44] Move tweakAlias function into the aliases.nix file, and rename it.
Date: Thu, 17 Mar 2016 21:35:48 +0000
Message-ID: <14000.patch.0b67f7cb5dfc@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/0b67f7cb5dfc2b5080b8e3046917a0a15bb5140d
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      | 14 +++++++++++++-
 pkgs/top-level/all-packages.nix |  7 +------
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f2e1bbc5102c..944de7919293 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2,9 +2,21 @@ self:
 
 with self;
 
+let
+  # Removind recurseForDerivation prevents derivations of aliased attribute
+  # set to appear while listing all the packages available.
+  removeRecurseForDerivations = _n: alias: with lib;
+    if alias.recurseForDerivations or false then
+      removeAttrs alias ["recurseForDerivations"]
+    else alias;
+
+  doNotDisplayTwice = aliases:
+    lib.mapAttrs removeRecurseForDerivations aliases;
+in
+
   ### Deprecated aliases - for backward compatibility
 
-rec {
+doNotDisplayTwice rec {
   accounts-qt = qt5.accounts-qt;  # added 2015-12-19
   adobeReader = adobe-reader;
   aircrackng = aircrack-ng; # added 2016-01-14
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d120339110d..188c548050ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16474,13 +16474,8 @@ let
 
 aliases = import ./aliases.nix self;
 
-tweakAlias = _n: alias: with lib;
-  if alias.recurseForDerivations or false then
-    removeAttrs alias ["recurseForDerivations"]
-  else alias;
-
 in
-  lib.mapAttrs tweakAlias aliases // helperFunctions // stdenvDefault // self // overrides;
+  aliases // helperFunctions // stdenvDefault // self // overrides;
 
 in
   pkgs

From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump nix version requirement to 1.10, fixes #10337
Date: Mon, 12 Oct 2015 06:32:32 +0000
Message-ID: <10340.patch.16f676ae2da7@nixpkgs.nixlore.dev>
In-Reply-To: <10340@nixpkgs.nixlore.dev>
References: <10340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10340/commits/16f676ae2da70e02e3e462bfe2189fae9ab731ef
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2d9885d we encourage to use 1.10 features (and we do use them),
but we only check for 1.8. This goes for both master and 15.09 nixpkgs versions.
---
 default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/default.nix b/default.nix
index bdbe13b3ea24..4a426e633d5c 100644
--- a/default.nix
+++ b/default.nix
@@ -1,7 +1,12 @@
-if ! builtins ? nixVersion || builtins.compareVersions "1.8" builtins.nixVersion == 1 then
+let
+  minVersion = "1.10";
+in
+  with builtins;
+  if ! builtins ? nixVersion || compareVersions minVersion nixVersion == 1 then
 
-  abort "This version of Nixpkgs requires Nix >= 1.8, please upgrade! See https://nixos.org/wiki/How_to_update_when_nix_is_too_old_to_evaluate_nixpkgs"
+    abort ("This version of Nixpkgs requires Nix >= ${minVersion}, please upgrade!"
+      + " See https://nixos.org/wiki/How_to_update_when_nix_is_too_old_to_evaluate_nixpkgs")
 
-else
+  else
 
-  import ./pkgs/top-level/all-packages.nix
+    import ./pkgs/top-level/all-packages.nix

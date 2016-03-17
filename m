From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/44] Move merge of stdenvDefault from the self attribute to the returned value of pkgsFun.
Date: Thu, 17 Mar 2016 21:35:47 +0000
Message-ID: <14000.patch.f7c86ee01841@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/f7c86ee01841f85b94b3823f381119faf7060810
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cb6b371427c..1d120339110d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -163,7 +163,7 @@ let
 
 };
 
-      self = with pkgs; stdenvDefault // {
+      self = with pkgs; {
 
   # Make some arguments passed to all-packages.nix available
   inherit system platform;
@@ -16480,7 +16480,7 @@ tweakAlias = _n: alias: with lib;
   else alias;
 
 in
-  lib.mapAttrs tweakAlias aliases // helperFunctions // self // overrides;
+  lib.mapAttrs tweakAlias aliases // helperFunctions // stdenvDefault // self // overrides;
 
 in
   pkgs

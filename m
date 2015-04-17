From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] emacs-packages: sanitize package names
Date: Fri, 17 Apr 2015 17:39:07 +0000
Message-ID: <7431.patch.3e38ed5222e2@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431/commits/3e38ed5222e22659901339d6bdcfc5451ab68d9b
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index a9796ba97dc4..b0687a56e4c0 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -26,7 +26,12 @@ let
 
   super = { inherit emacs; } // lib.mapAttrs package json;
 
-  json = builtins.fromJSON (builtins.readFile path);
+  json =
+    lib.mapAttrs (n: p: p // { deps = if p.deps == null then p.deps else cleanUpNames p.deps; })
+    (cleanUpNames (builtins.fromJSON (builtins.readFile path)));
+
+  cleanUpNames = lib.mapAttrs' (name:
+    lib.nameValuePair (lib.replaceChars ["@"] ["at"] name));
 
   callPackage = newScope { mkDerivation = melpaBuild; emacs-packages = self; };
 

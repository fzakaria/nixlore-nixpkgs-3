From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] emacs-packages: only warn for missing dependencies
Date: Fri, 17 Apr 2015 17:39:08 +0000
Message-ID: <7431.patch.b12e081ac6b8@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431/commits/b12e081ac6b8d09344055bf8aa11b22c34786aa8
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index b0687a56e4c0..1167f7f82b28 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -67,7 +67,7 @@ let
                 lookupDep = dep:
                   if lib.hasAttr dep emacs-packages
                   then lib.getAttr dep emacs-packages
-                  else throw "${pname}: unknown dependency ${dep}";
+                  else builtins.trace "${pname}: unknown dependency ${dep}" null;
             in map lookupDep depNames;
 
           meta = {

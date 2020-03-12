From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toplevel: allow searching emacsPackages
Date: Thu, 12 Mar 2020 00:51:21 +0000
Message-ID: <82370.patch.94ddd4803842@nixpkgs.nixlore.dev>
In-Reply-To: <82370@nixpkgs.nixlore.dev>
References: <82370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82370/commits/94ddd480384261bc6274dffdee451a82b4c7ec52
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79fa50cf6a1e..bf8c2e3b29c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18929,7 +18929,7 @@ in
   elvis = callPackage ../applications/editors/elvis { };
 
   emacs = emacs26;
-  emacsPackages = emacs26Packages;
+  emacsPackages = recurseIntoAttrs emacs26Packages;
   emacs-nox = emacs26-nox;
 
   emacs26 = callPackage ../applications/editors/emacs {

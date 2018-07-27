From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: remove deprecation warning for nixpkgsVersion
Date: Fri, 27 Jul 2018 20:48:43 +0000
Message-ID: <44165.patch.c12a9e8460e0@nixpkgs.nixlore.dev>
In-Reply-To: <44165@nixpkgs.nixlore.dev>
References: <44165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44165/commits/c12a9e8460e03a7c0d9123d3f47c023d92ebb73b
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index b75e81eb7352..161e976c9860 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -105,7 +105,7 @@ rec {
     then lib.strings.fileContents suffixFile
     else "pre-git";
 
-  nixpkgsVersion = builtins.trace "`lib.nixpkgsVersion` is deprecated, use `lib.version` instead!" version;
+  nixpkgsVersion = version;
 
   # Whether we're being called by nix-shell.
   inNixShell = builtins.getEnv "IN_NIX_SHELL" != "";

From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/trivial: remove deprecation warning for `lib.nixpkgsVersion`.
Date: Sun, 05 Aug 2018 11:19:16 +0000
Message-ID: <44498.patch.a21610520772@nixpkgs.nixlore.dev>
In-Reply-To: <44498@nixpkgs.nixlore.dev>
References: <44498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44498/commits/a21610520772de052082f88bb5e8e94f2b49732f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally introduced in #39416 (1),
however it causes confusion and shouldn't be deprecated (2)(3).

/cc @edolstra

(1) https://github.com/NixOS/nixpkgs/pull/39416#discussion_r183845745
(2) https://github.com/NixOS/nixpkgs/commit/9274ea390348e17f766732e7fbd335e3bc164954#commitcomment-29951594
(3) https://github.com/NixOS/nix/pull/2291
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

From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stage: Deprecate `system` for `stdenv.system`
Date: Tue, 28 Aug 2018 20:26:02 +0000
Message-ID: <45717.patch.80519362636c@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717/commits/80519362636c7ac08d3f3344ec6c62149bd248e5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have my own reasons, but these should be most palatable to others:

 - @Dezgeg prefers `stdenv.*Platform` to `*Platform`, so by analogy it's
 always better to refer to properties of the standard environment from
 the standard environment.

 - @edolstra is trying to limit the presence of non-packages at the top
 level. `system` is not a derivation.
---
 pkgs/top-level/stage.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index ff09fa5ad1fd..a7376be9f5d1 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -89,7 +89,9 @@ let
     targetPlatform = lib.warn
       "top-level `targetPlatform` is deprecated since 18.09. Please use `stdenv.targetPlatform`."
       super.stdenv.targetPlatform;
-    inherit (super.stdenv.hostPlatform) system;
+    system = lib.warn
+      ("top-level `system` is deprecated since 18.09. Please use `stdenv.system` or `stdenv.hostPlatform.system`.")
+      super.stdenv.hostPlatform.system;
   };
 
   splice = self: super: import ./splice.nix lib self (buildPackages != null);

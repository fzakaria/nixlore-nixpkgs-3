From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: Deprecate non-list configureFlags
Date: Fri, 31 Aug 2018 21:24:51 +0000
Message-ID: <45886.patch.7c82effc8c16@nixpkgs.nixlore.dev>
In-Reply-To: <45886@nixpkgs.nixlore.dev>
References: <45886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45886/commits/7c82effc8c165c6d6cf0a1a7a9cdeb79f4200f0b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point it would be nice to remove suppport for this altogether.
---
 pkgs/stdenv/generic/make-derivation.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 8af6d0e04008..f3c58a0a9c25 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -209,8 +209,12 @@ rec {
 
           # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
           configureFlags = let inherit (lib) optional elem; in
-            (/**/ if lib.isString configureFlags then [configureFlags]
-             else if configureFlags == null      then []
+            (/**/ if lib.isString configureFlags then builtins.trace
+               "String `configureFlags` is deprecated since 18.09. Please use a list of flags, each a string."
+               [configureFlags]
+             else if configureFlags == null then builtins.trace
+               "Null `configureFlags` is deprecated since 18.09. Please use the empty list, `[]`"
+               []
              else                                     configureFlags)
             ++ optional (elem "build"  configurePlatforms) "--build=${stdenv.buildPlatform.config}"
             ++ optional (elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}"

From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] stdenv: improve error message when env contains a bad type
Date: Sun, 27 Oct 2019 10:49:11 +0000
Message-ID: <72074.patch.eb26c487f326@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/eb26c487f326f964f3ba918dc7cda776d8ac8852
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 305ab900afb3..2194f812cf61 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -228,8 +228,10 @@ in rec {
           args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
           inherit stdenv;
 
-          env =
-            assert lib.all (v: lib.isString v || lib.isBool v || lib.isInt v) (lib.attrValues env);
+          env = lib.mapAttrs
+            (k: v: if lib.isString v || lib.isBool v || lib.isInt v
+                   then v
+                   else throw "Environment variable '${k}' is a ${builtins.typeOf v} but should be a string, boolean or integer")
             env;
 
           # The `system` attribute of a derivation has special meaning to Nix.

From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: check license later than now (no hash changes)
Date: Wed, 07 Jan 2015 16:48:34 +0000
Message-ID: <5628.patch.b8705aaf0f24@nixpkgs.nixlore.dev>
In-Reply-To: <5628@nixpkgs.nixlore.dev>
References: <5628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5628/commits/b8705aaf0f24bf03b2ca221f4b5374d6817e8eca
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes `nix-env -qa` always include unfree packages.
The error is still thrown on package derivation instantiation.

I had to move the check to an ugly place,
as even the innermost attrmap was evaluated by `nix-env -qa`.
---
 pkgs/stdenv/generic/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 53940d211199..4473a5ae5347 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -65,9 +65,7 @@ let
           to ~/.nixpkgs/config.nix.
         '';
     in
-    if !allowUnfree && isUnfree (lib.lists.toList attrs.meta.license or []) && !allowUnfreePredicate attrs then
-      throwEvalHelp "Unfree" "has an unfree license"
-    else if !allowBroken && attrs.meta.broken or false then
+    if !allowBroken && attrs.meta.broken or false then
       throwEvalHelp "Broken" "is marked as broken"
     else if !allowBroken && attrs.meta.platforms or null != null && !lib.lists.elem result.system attrs.meta.platforms then
       throwEvalHelp "Broken" "is not supported on ‘${result.system}’"
@@ -82,7 +80,14 @@ let
           crossConfig = attrs.crossConfig or null;
         in
         {
-          builder = attrs.realBuilder or shell;
+          builder =
+            # (un)free-ness test moved here to let nix-env -qa show even unfree packages
+            if !allowUnfree && isUnfree (lib.lists.toList attrs.meta.license or [])
+                && !allowUnfreePredicate attrs
+            then
+              throwEvalHelp "Unfree" "has an unfree license"
+            else
+              attrs.realBuilder or shell;
           args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
           stdenv = result;
           system = result.system;

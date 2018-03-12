From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] optCall: move from nixpkgs module to lib
Date: Mon, 12 Mar 2018 02:06:13 +0000
Message-ID: <36842.patch.3779b083b3c0@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842/commits/3779b083b3c082ec181d7e8cbfafb16ee053e832
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix                | 2 +-
 lib/trivial.nix                | 2 ++
 nixos/modules/misc/nixpkgs.nix | 5 -----
 3 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 7bd02106f7b6..675dd7906235 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -57,7 +57,7 @@ let
     inherit (trivial) id const concat or and boolToString mergeAttrs
       flip mapNullable inNixShell min max importJSON warn info
       nixpkgsVersion mod compare splitByAndCompare
-      functionArgs setFunctionArgs isFunction;
+      functionArgs setFunctionArgs isFunction optCall;
 
     inherit (fixedPoints) fix fix' extends composeExtensions
       makeExtensible makeExtensibleWithCustomName;
diff --git a/lib/trivial.nix b/lib/trivial.nix
index a928e1dbca98..8e3110e0dd7b 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -160,4 +160,6 @@ rec {
 
   isFunction = f: builtins.isFunction f ||
     (f ? __functor && isFunction (f.__functor f));
+
+  optCall = f: x: if isFunction f then f x else f;
 }
diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 11bd148d5dee..6c428852196c 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -8,11 +8,6 @@ let
   isConfig = x:
     builtins.isAttrs x || lib.isFunction x;
 
-  optCall = f: x:
-    if lib.isFunction f
-    then f x
-    else f;
-
   mergeConfig = lhs_: rhs_:
     let
       lhs = optCall lhs_ { inherit pkgs; };

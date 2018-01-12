From: "Alexander Oloo" <alekcz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] keep i686 but add osx
Date: Fri, 12 Jan 2018 05:25:18 +0000
Message-ID: <33771.patch.b59129845947@nixpkgs.nixlore.dev>
In-Reply-To: <33771@nixpkgs.nixlore.dev>
References: <33771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33771/commits/b59129845947b2b09a5edc4e3a06c684b4fad2e8
X-GitHub-Login: alekcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/pixie/default.nix | 2 +-
 pkgs/development/interpreters/pixie/dust.nix    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/pixie/default.nix b/pkgs/development/interpreters/pixie/default.nix
index ffb0ab3999a7..9915b012d2a8 100644
--- a/pkgs/development/interpreters/pixie/default.nix
+++ b/pkgs/development/interpreters/pixie/default.nix
@@ -79,7 +79,7 @@ let
       description = "A clojure-like lisp, built with the pypy vm toolkit";
       homepage = https://github.com/pixie-lang/pixie;
       license = stdenv.lib.licenses.lgpl3;
-      platforms = ["x86_64-linux" "x86_64-darwin"];
+      platforms = ["x86_64-linux" "i686-linux" "x86_64-darwin"];
     };
   };
 in build (builtins.getAttr variant variants)
diff --git a/pkgs/development/interpreters/pixie/dust.nix b/pkgs/development/interpreters/pixie/dust.nix
index c4995ac4d6d1..4a7f3423defd 100644
--- a/pkgs/development/interpreters/pixie/dust.nix
+++ b/pkgs/development/interpreters/pixie/dust.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
     description = "Provides tooling around pixie, e.g. a nicer repl, running tests and fetching dependencies";
     homepage = src.meta.homepage;
     license = stdenv.lib.licenses.lgpl3;
-    platforms = ["x86_64-linux" "x86_64-darwin"];
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
   };
 }

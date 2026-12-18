From: "Chris McDevitt" <christophermcdevitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka-unwrapped: 1.13.229 -> 1.13.232
Date: Fri, 18 Dec 2026 16:02:55 +0000
Message-ID: <604267.patch.b10d74f7dad6@nixpkgs.nixlore.dev>
In-Reply-To: <604267@nixpkgs.nixlore.dev>
References: <604267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604267/commits/b10d74f7dad60d171e5aa3fd4cd0f61a63937f86
X-GitHub-Login: minimal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update babashka and fix the update script so automatic updates work
again.

https://github.com/babashka/babashka/blob/v1.13.232/CHANGELOG.md

The update script was failing because of a libarchive 3.8.10 regression
causing zip from pipe to fail.

Since 3.8.11 is not in nixpkgs yet, change to downloading and extracting
separately without a pipe.

Assisted-by: pi (DeepSeek V4.1 Flash 1214)
---
 pkgs/by-name/ba/babashka-unwrapped/package.nix | 15 +++++++++------
 pkgs/by-name/ba/babashka/clojure-tools.nix     |  4 ++--
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/babashka-unwrapped/package.nix b/pkgs/by-name/ba/babashka-unwrapped/package.nix
index f822f30c1a1a..448d3955c6cc 100644
--- a/pkgs/by-name/ba/babashka-unwrapped/package.nix
+++ b/pkgs/by-name/ba/babashka-unwrapped/package.nix
@@ -20,11 +20,11 @@ let
 in
 buildGraalvmNativeImage (finalAttrs: {
   pname = "babashka-unwrapped";
-  version = "1.13.229";
+  version = "1.13.232";
 
   src = fetchurl {
     url = "https://github.com/babashka/babashka/releases/download/v${finalAttrs.version}/babashka-${finalAttrs.version}-standalone.jar";
-    sha256 = "sha256-mhsgcFMA3OWFt4QVBFdshg85QuAcfxG7r8y68e/KtwM=";
+    sha256 = "sha256-O7uo2PU+UdTVyqhQkvauOdGdoo/hbOckTJUIDPVgRMA=";
   };
 
   nativeBuildInputs = [
@@ -101,10 +101,13 @@ buildGraalvmNativeImage (finalAttrs: {
       exit 0
     fi
 
-    clojure_tools_version=$(curl \
-      -fsL \
-      "https://github.com/babashka/babashka/releases/download/''${latest_version}/babashka-''${latest_version/v/}-standalone.jar" \
-      | bsdtar -qxOf - borkdude/deps.clj \
+    tmpJar="$(mktemp)"
+    trap 'rm -f "$tmpJar"' EXIT
+
+    curl -fsL -o "$tmpJar" \
+      "https://github.com/babashka/babashka/releases/download/''${latest_version}/babashka-''${latest_version/v/}-standalone.jar"
+
+    clojure_tools_version=$(bsdtar -xOf "$tmpJar" borkdude/deps.clj \
       | ${lib.getExe finalAttrs.finalPackage} -I -o -e "(or (some->> *input* (filter #(= '(def version) (take 2 %))) first last last last) (throw (ex-info \"Couldn't find expected '(def version ...)' form in 'borkdude/deps.clj'.\" {})))")
 
     update-source-version babashka.clojure-tools "$clojure_tools_version" \
diff --git a/pkgs/by-name/ba/babashka/clojure-tools.nix b/pkgs/by-name/ba/babashka/clojure-tools.nix
index 7941aaafe7d0..5e944670a5c4 100644
--- a/pkgs/by-name/ba/babashka/clojure-tools.nix
+++ b/pkgs/by-name/ba/babashka/clojure-tools.nix
@@ -7,10 +7,10 @@
 }:
 clojure.overrideAttrs (previousAttrs: {
   pname = "babashka-clojure-tools";
-  version = "1.12.6.1673";
+  version = "1.12.8.1686";
 
   src = fetchurl {
     url = previousAttrs.src.url;
-    hash = "sha256-/pGUhY511a8TwuKv+S1xBnTVvFEF8rQvkKfZTYLsAjw=";
+    hash = "sha256-BhVHbJ5PNiEhaWU7cCOpqXAxM8MsmNOGsYe/sMj40Fk=";
   };
 })

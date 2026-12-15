From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roc-toolkit: enable strictDeps, structuredAttrs, modernize
Date: Tue, 15 Dec 2026 23:59:44 +0000
Message-ID: <603003.patch.3c95ff24d51d@nixpkgs.nixlore.dev>
In-Reply-To: <603003@nixpkgs.nixlore.dev>
References: <603003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603003/commits/3c95ff24d51ddf7d58c419398dd2bdb514d024b7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roc-toolkit/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/roc-toolkit/package.nix b/pkgs/by-name/ro/roc-toolkit/package.nix
index 40ee10c1fccb..8dc542d14308 100644
--- a/pkgs/by-name/ro/roc-toolkit/package.nix
+++ b/pkgs/by-name/ro/roc-toolkit/package.nix
@@ -20,6 +20,7 @@
   sox_ng,
   libsndfileSupport ? true,
   libsndfile,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "roc-streaming";
     repo = "roc-toolkit";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-53irDq803dTg0YqtC1SOXmYNGypSMAEK+9HJ65pR5PA=";
   };
 
@@ -56,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional soxSupport sox_ng
   ++ lib.optional libsndfileSupport libsndfile;
 
+  strictDeps = true;
+
   sconsFlags =
     lib.optionals (!stdenv.hostPlatform.isDarwin) [
       "--build=${stdenv.buildPlatform.config}"
@@ -83,11 +86,16 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS = "-lpthread";
   };
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     description = "Roc is a toolkit for real-time audio streaming over the network";
     homepage = "https://github.com/roc-streaming/roc-toolkit";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ bgamari ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "roc" ];
   };
 })

From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openexr: use system openjph and zstd
Date: Wed, 30 Dec 2026 21:18:23 +0000
Message-ID: <609579.patch.847ad97f7ccd@nixpkgs.nixlore.dev>
In-Reply-To: <609579@nixpkgs.nixlore.dev>
References: <609579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609579/commits/847ad97f7ccd60a7a6c5dcb51e3ceceba1bfed49
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we generally prefer that packages use our system versions of libraries
instead of the vendored versions, as that allows us to ship security
updates in one place rather than waiting for each user to update on
their own. see, for example, the recent zstd 1.6.0 release which we
shipped very quickly but would have had to wait for openexr to cut a
release to patch.
---
 pkgs/by-name/op/openexr/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
index 0a2ac6ecbef1..5bcfca786eff 100644
--- a/pkgs/by-name/op/openexr/package.nix
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -7,6 +7,8 @@
   ctestCheckHook,
   imath,
   libdeflate,
+  openjph,
+  zstd,
   pkg-config,
   libjxl,
   pkgsCross,
@@ -50,10 +52,14 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
   ];
+
   propagatedBuildInputs = [
     imath
     libdeflate
+    openjph
+    zstd
   ];
+
   nativeCheckInputs = [
     ctestCheckHook
   ];

From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openexr: forcibly disallow vendored dependencies
Date: Wed, 30 Dec 2026 21:18:24 +0000
Message-ID: <609579.patch.89235261e3c3@nixpkgs.nixlore.dev>
In-Reply-To: <609579@nixpkgs.nixlore.dev>
References: <609579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609579/commits/89235261e3c304802588c6a25a8fa20e7608c96e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream's build system tries to be smart and fall back to the vendored
library in some cases, but we don't want that. we always want to use the
system library, and if there's an issue with it, patch the library in
nixpkgs.
---
 pkgs/by-name/op/openexr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
index 5bcfca786eff..5f2f2d6991c9 100644
--- a/pkgs/by-name/op/openexr/package.nix
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -38,8 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/AcademySoftwareFoundation/openexr/issues/1556
     lib.optional stdenv.hostPlatform.isMusl ./disable-iex-test.patch;
 
+  # ensure that the build system doesn't silently fall back to vendored
+  # dependencies, as it is wont to do.
+  #
   # tests are determined to use /var/tmp on unix
   postPatch = ''
+    rm -r external
+
     cat <(find . -name tmpDir.h) <(echo src/test/OpenEXRCoreTest/main.cpp) | while read -r f ; do
       substituteInPlace $f --replace-fail '/var/tmp' "$TMPDIR"
     done

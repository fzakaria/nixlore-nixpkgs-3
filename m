From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcap_ng: 0.9.6 -> 1.0
Date: Tue, 22 Dec 2026 02:43:01 +0000
Message-ID: <605824.patch.65c8b434d8bf@nixpkgs.nixlore.dev>
In-Reply-To: <605824@nixpkgs.nixlore.dev>
References: <605824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605824/commits/65c8b434d8bfdc63c291cf6dfa750f0a5f90aa66
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/stevegrubb/libcap-ng/blob/v1.0/ChangeLog
diff: https://github.com/stevegrubb/libcap-ng/compare/v0.9.6...v1.0
---
 pkgs/by-name/li/libcap_ng/package.nix | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index a7d3b1ddb757..cd838ab086b5 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
   pkg-config,
   swig,
@@ -15,29 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcap-ng";
-  version = "0.9.6";
+  version = "1.0";
 
   src = fetchFromGitHub {
     owner = "stevegrubb";
     repo = "libcap-ng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+2u3clE04++YfHbTCQAIY9uKmfks9fsPZnVQNE/CmvY=";
+    hash = "sha256-qBrMt3rVquFt+qCRbTSYLDqSkYVDlz3Z/4EKLbYMaUg=";
   };
 
-  patches = [
-    # https://github.com/stevegrubb/libcap-ng/issues/85
-    (fetchpatch {
-      # static musl has tests failing to compile
-      url = "https://github.com/stevegrubb/libcap-ng/commit/ef1b34928455fa31ff5427d6ad4166406d5a1df1.patch";
-      hash = "sha256-7EZC87RoVH2Dkg859rRXt2A+GhRJVajn/DpmYBUuEBI=";
-    })
-    (fetchpatch {
-      # tests fail when building on a host with alpine kernel
-      url = "https://github.com/stevegrubb/libcap-ng/commit/b346f998af31febfb7d0915d0cf5e633a5262e88.patch";
-      hash = "sha256-b+OOY4XFXxK7sAH8/PUJ8oDPVtH84LYrzcEvhPfB9QI=";
-    })
-  ];
-
   # NEWS needs to exist or else the build fails
   postPatch = ''
     touch NEWS
@@ -108,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preCheck = ''
-    patchShebangs bindings/test bindings/python3/test
+    patchShebangs bindings/test bindings/python3/test utils/test
   '';
 
   meta = {

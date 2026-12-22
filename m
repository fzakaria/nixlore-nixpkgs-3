From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libarchive: 3.8.10 -> 3.8.12
Date: Tue, 22 Dec 2026 06:02:11 +0000
Message-ID: <605866.patch.799c725db7e9@nixpkgs.nixlore.dev>
In-Reply-To: <605866@nixpkgs.nixlore.dev>
References: <605866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605866/commits/799c725db7e9699a87ece6ca11548a6d0650002a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop both patches included upstream in 3.8.11.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libarchive/package.nix | 23 ++---------------------
 1 file changed, 2 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index ce38cf7e8bde..132200be211c 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   acl,
   attr,
   autoreconfHook,
@@ -34,33 +33,15 @@ assert xarSupport -> libxml2 != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libarchive";
-  version = "3.8.10";
+  version = "3.8.12";
 
   src = fetchFromGitHub {
     owner = "libarchive";
     repo = "libarchive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B2leEyMwSy7YSEMKSTsgfeBbKo4kOQPU0ME0XWuZMik=";
+    hash = "sha256-SzzkC7fmKx+TagDMG/uDrNZFqXONWrN/JrOwqoWqt6I=";
   };
 
-  patches = [
-    # fixes test_create_child_environment test
-    # https://github.com/libarchive/libarchive/issues/3676
-    # https://github.com/libarchive/libarchive/pull/3677
-    (fetchpatch {
-      name = "archive-read-fix-large-child-environment-test.patch";
-      url = "https://github.com/libarchive/libarchive/commit/28d2900e51b6d20f22d3a74eca6ddac5939ef104.patch";
-      hash = "sha256-4vL54mn8iblIMB7i46nSDc/CXl2eyrZ43Tj+QOgC4mk=";
-    })
-
-    # fixes Lix test deadlock and general questionable behavior
-    # https://github.com/libarchive/libarchive/pull/3693
-    (fetchpatch {
-      url = "https://github.com/libarchive/libarchive/commit/032c0ddead2f7acb5be56a0577159e03b3d4dc69.patch";
-      hash = "sha256-KM4/R15uwNT7A0qhwrxfpMzYulxLFkuicVnvN7EnFbs=";
-    })
-  ];
-
   outputs = [
     "out"
     "lib"

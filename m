From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib: fix builds on embedded targets
Date: Sun, 20 Dec 2026 04:02:10 +0000
Message-ID: <604930.patch.39e936d3ee54@nixpkgs.nixlore.dev>
In-Reply-To: <604930@nixpkgs.nixlore.dev>
References: <604930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604930/commits/39e936d3ee54b100bd4173d5827fb76d8fd85391
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/libraries/zlib/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 4e292e3f9791..32e730c79ab7 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  shared ? !stdenv.hostPlatform.isStatic,
+  shared ? !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries,
   # zlib's hand-written `./configure` script is a bit buggy, and it always
   # builds the static library. The `--enable-shared` argument (alias to
   # `--shared`) makes it build the shared library too. The `--static` argument
@@ -111,6 +111,16 @@ stdenv.mkDerivation (finalAttrs: {
         [ "-static-libgcc" ] ++ lib.optional stdenv.hostPlatform.isCygwin "-DHAVE_UNISTD_H"
       );
     }
+    //
+      lib.optionalAttrs
+        (
+          (stdenv.hostPlatform.libc == "newlib" || stdenv.hostPlatform.libc == "newlib-nano")
+          && stdenv.cc.isGNU
+        )
+        {
+          # Link configure checks and examples with Newlib's system call stubs.
+          LDFLAGS = "--specs=nosys.specs";
+        }
     //
       lib.optionalAttrs
         (

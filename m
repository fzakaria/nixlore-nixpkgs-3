From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] minimal-bootstrap.binutils-static: set sysroot
Date: Fri, 18 Dec 2026 09:11:55 +0000
Message-ID: <604116.patch.1f7ee8c380c0@nixpkgs.nixlore.dev>
In-Reply-To: <604116@nixpkgs.nixlore.dev>
References: <604116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604116/commits/1f7ee8c380c04f0d2ca9f929e01196b8511539b6
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once we begin using a cross-linker out of this stage of the bootstrap,
we will need its sysroot to be set. Otherwise it will not search the
RUNPATH properly.
---
 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index 783b69a51fd5..a5d52d98bfb9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -53,7 +53,11 @@ let
     # Turn on --enable-new-dtags by default to make the linker set
     # RUNPATH instead of RPATH on binaries.  This is important because
     # RUNPATH can be overridden using LD_LIBRARY_PATH at runtime.
+    # Also, set sysroot. This has the undocumented effect that a cross-
+    # linker will search the RUNPATH of dependency .so's, matching a
+    # native linker's behavior with or without a sysroot configured.
     "--enable-new-dtags"
+    "--with-sysroot=/"
 
     # By default binutils searches $libdir for libraries. This brings in
     # libbfd and libopcodes into a default visibility. Drop default lib

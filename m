From: "Victor Shlein" <kisik21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/stage-1: added f2fs-tools' tools for resizing
Date: Mon, 18 Jun 2018 22:27:32 +0000
Message-ID: <42183.patch.b44d3045421b@nixpkgs.nixlore.dev>
In-Reply-To: <42183@nixpkgs.nixlore.dev>
References: <42183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42183/commits/b44d3045421bfd9857a4cecae4250e88a973f015
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 55bb6d3449c5..21f2fdb41582 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -126,6 +126,10 @@ let
       ${optionalString (any (fs: fs.autoResize) fileSystems) ''
         # We need mke2fs in the initrd.
         copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/resize2fs
+        # Copy also f2fs-tools' fsck and resize
+        # TODO: separate these in case no f2fs fs are present
+        copy_bin_and_libs ${pkgs.f2fs-tools}/sbin/fsck.f2fs
+        copy_bin_and_libs ${pkgs.f2fs-tools}/sbin/resize.f2fs
       ''}
 
       # Copy secrets if needed.

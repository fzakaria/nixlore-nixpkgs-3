From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/5]_nixos/system-path:_don=E2=80=99t_pull_in_glibc_dire?= =?utf-8?q?ctly?=
Date: Sat, 27 Oct 2018 21:38:50 +0000
Message-ID: <49311.patch.413ee24b0855@nixpkgs.nixlore.dev>
In-Reply-To: <49311@nixpkgs.nixlore.dev>
References: <49311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49311/commits/413ee24b0855ae85b2ad45b4645f9822e4c34db7
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These binaries are provided by glibc, but we don’t want to pull them
directly from glibc in case another libc is being used. Instead, we
can use some indirect packages that will use whatever libc you are
linking against:

- getent
- getconf
- ldd
---
 nixos/modules/config/system-path.nix                  | 4 +++-
 nixos/modules/system/activation/activation-script.nix | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index c07e19bd03c4..50b212068816 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -19,7 +19,9 @@ let
       pkgs.diffutils
       pkgs.findutils
       pkgs.gawk
-      pkgs.glibc # for ldd, getent
+      pkgs.getent
+      pkgs.getconf
+      pkgs.ldd
       pkgs.gnugrep
       pkgs.gnupatch
       pkgs.gnused
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index b1eaf0189562..0ed7c0f53eb9 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -21,7 +21,7 @@ let
     [ coreutils
       gnugrep
       findutils
-      glibc # needed for getent
+      getent
       shadow
       nettools # needed for hostname
       utillinux # needed for mount and mountpoint

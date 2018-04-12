From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] unixtools: add mount, umount for darwin
Date: Thu, 12 Apr 2018 23:40:28 +0000
Message-ID: <38880.patch.1914ef6040ce@nixpkgs.nixlore.dev>
In-Reply-To: <38880@nixpkgs.nixlore.dev>
References: <38880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38880/commits/1914ef6040cee60b6dde0654b1080e8d29c78aeb
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/unix-tools.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
index 2d62d4e6c64c..3041ef4f16bc 100644
--- a/pkgs/top-level/unix-tools.nix
+++ b/pkgs/top-level/unix-tools.nix
@@ -69,6 +69,7 @@ in rec {
   };
   mount = singleBinary "mount" {
     linux = pkgs.utillinux;
+    darwin = pkgs.darwin.diskdev_cmds;
   };
   netstat = singleBinary "netstat" {
     linux = pkgs.nettools;
@@ -96,6 +97,7 @@ in rec {
   };
   umount = singleBinary "umount" {
     linux = pkgs.utillinux;
+    darwin = pkgs.darwin.diskdev_cmds;
   };
   whereis = singleBinary "whereis" {
     linux = pkgs.utillinux;

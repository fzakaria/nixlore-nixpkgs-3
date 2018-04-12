From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools.modprobe: fix
Date: Thu, 12 Apr 2018 16:09:48 +0000
Message-ID: <38860.patch.0b9ca7875a8e@nixpkgs.nixlore.dev>
In-Reply-To: <38860@nixpkgs.nixlore.dev>
References: <38860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38860/commits/0b9ca7875a8eefd869fba5bd5837115ee0367eb4
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/unix-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
index 8adb56f37f13..89f5e464d5aa 100644
--- a/pkgs/top-level/unix-tools.nix
+++ b/pkgs/top-level/unix-tools.nix
@@ -64,7 +64,7 @@ in rec {
     linux = pkgs.utillinux;
   };
   modprobe = singleBinary "modprobe" {
-    linux = pkgs.utillinux;
+    linux = pkgs.kmod;
   };
   more = singleBinary "more" {
     linux = pkgs.utillinux;

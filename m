From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a list of platforms organized by architecture
Date: Sun, 22 Feb 2015 10:59:59 +0000
Message-ID: <6511.patch.0c10b8a64a1a@nixpkgs.nixlore.dev>
In-Reply-To: <6511@nixpkgs.nixlore.dev>
References: <6511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6511/commits/0c10b8a64a1a74d1dc968923a070d5d8f332c277
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/platforms.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/platforms.nix b/lib/platforms.nix
index 93ede5cef084..e290b7cfdd1d 100644
--- a/lib/platforms.nix
+++ b/lib/platforms.nix
@@ -13,4 +13,7 @@ rec {
   none = [];
   allBut = platforms: lists.filter (x: !(builtins.elem x platforms)) all;
   mesaPlatforms = ["i686-linux" "x86_64-linux" "x86_64-darwin" "armv5tel-linux" "armv6l-linux"];
+  x64 = ["x86_64-linux" "x86_64-darwin" "x86_64-freebsd" "x86_64-openbsd" "x86_64-netbsd" "x86_64-cygwin"];
+  i686 = ["i686-linux" "i686-freebsd" "i686-netbsd" "i686-cygwin"];
+  arm = ["armv5tel-linux" "armv6l-linux" "armv7l-linux" "mips64el-linux"];
 }

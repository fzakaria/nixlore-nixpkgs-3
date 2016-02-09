From: "Tomas Hlavaty" <tom@logand.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add armv7l-linux to mesaPlatforms
Date: Tue, 09 Feb 2016 21:45:11 +0000
Message-ID: <12900.patch.af64bedaca73@nixpkgs.nixlore.dev>
In-Reply-To: <12900@nixpkgs.nixlore.dev>
References: <12900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12900/commits/af64bedaca73c660d6a3d0424981f9fe58ee9a52
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/platforms.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/platforms.nix b/lib/platforms.nix
index 750829da3751..5ac0b5287145 100644
--- a/lib/platforms.nix
+++ b/lib/platforms.nix
@@ -13,7 +13,7 @@ rec {
   all = linux ++ darwin ++ cygwin ++ freebsd ++ openbsd ++ netbsd ++ illumos;
   none = [];
   allBut = platforms: lists.filter (x: !(builtins.elem x platforms)) all;
-  mesaPlatforms = ["i686-linux" "x86_64-linux" "x86_64-darwin" "armv5tel-linux" "armv6l-linux"];
+  mesaPlatforms = ["i686-linux" "x86_64-linux" "x86_64-darwin" "armv5tel-linux" "armv6l-linux" "armv7l-linux"];
   x86_64 = ["x86_64-linux" "x86_64-darwin" "x86_64-freebsd" "x86_64-openbsd" "x86_64-netbsd" "x86_64-cygwin"];
   i686 = ["i686-linux" "i686-freebsd" "i686-netbsd" "i686-cygwin"];
   arm = ["armv5tel-linux" "armv6l-linux" "armv7l-linux" ];

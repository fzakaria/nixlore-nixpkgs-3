From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devmem2: use $CC instead of cc to build
Date: Sun, 17 Mar 2019 18:06:41 +0000
Message-ID: <57817.patch.9baa5656d7c6@nixpkgs.nixlore.dev>
In-Reply-To: <57817@nixpkgs.nixlore.dev>
References: <57817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57817/commits/9baa5656d7c6726315033ccb4efd5da75ea11ccb
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/devmem2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/devmem2/default.nix b/pkgs/os-specific/linux/devmem2/default.nix
index e38a76ca8912..cd1400b41fc2 100644
--- a/pkgs/os-specific/linux/devmem2/default.nix
+++ b/pkgs/os-specific/linux/devmem2/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "format" ];  # fix compile error
 
   buildCommand = ''
-    cc "$src" -o devmem2
+    $CC "$src" -o devmem2
     install -D devmem2 "$out/bin/devmem2"
   '';
 

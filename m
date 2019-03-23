From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anbox: fix build on x86_64-linux
Date: Sat, 23 Mar 2019 19:59:29 +0000
Message-ID: <58185.patch.fba697daef0b@nixpkgs.nixlore.dev>
In-Reply-To: <58185@nixpkgs.nixlore.dev>
References: <58185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58185/commits/fba697daef0b9ea7afee34de4e8d798586490de0
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86-64-linux` was a typo; there needs to be an underscore in there.
---
 pkgs/os-specific/linux/anbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
index fe9afb5d00fb..a21a0bb58bd8 100644
--- a/pkgs/os-specific/linux/anbox/default.nix
+++ b/pkgs/os-specific/linux/anbox/default.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation rec {
     description = "Android in a box";
     license = licenses.gpl2;
     maintainers = with maintainers; [ edwtjo ];
-    platforms = [ "armv7l-linux" "aarch64-linux" "x86-64-linux" ];
+    platforms = [ "armv7l-linux" "aarch64-linux" "x86_64-linux" ];
   };
 
 }

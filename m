From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apt-offline: set platforms to linux
Date: Wed, 26 Feb 2014 05:35:22 +0000
Message-ID: <1837.patch.c6e4e366e573@nixpkgs.nixlore.dev>
In-Reply-To: <1837@nixpkgs.nixlore.dev>
References: <1837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1837/commits/c6e4e366e573fe7196f788394b31bac2849992d2
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Only tested on Linux; might work on other systems.)
---
 pkgs/tools/misc/apt-offline/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/apt-offline/default.nix b/pkgs/tools/misc/apt-offline/default.nix
index 7c778fe38a1e..219cb2139f58 100644
--- a/pkgs/tools/misc/apt-offline/default.nix
+++ b/pkgs/tools/misc/apt-offline/default.nix
@@ -23,6 +23,6 @@ buildPythonPackage rec {
     description = "offline APT package manager";
     license = licenses.gpl3;
     maintainers = [ maintainers.falsifian ];
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }

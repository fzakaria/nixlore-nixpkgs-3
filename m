From: "Allan Espinosa" <allan.espinosa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-cacher-ng: disable on OSX
Date: Thu, 07 Apr 2016 16:59:57 +0000
Message-ID: <14519.patch.16b12fbd8792@nixpkgs.nixlore.dev>
In-Reply-To: <14519@nixpkgs.nixlore.dev>
References: <14519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14519/commits/16b12fbd87929e0604365cbffffb3273b8d74b6d
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fmemopen() doesn't exist on OSX. This causes the builds to fail.
---
 pkgs/servers/http/apt-cacher-ng/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/apt-cacher-ng/default.nix b/pkgs/servers/http/apt-cacher-ng/default.nix
index 9e485946a18d..8958b51e873a 100644
--- a/pkgs/servers/http/apt-cacher-ng/default.nix
+++ b/pkgs/servers/http/apt-cacher-ng/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
     description = "A caching proxy specialized for linux distribution files";
     homepage = https://www.unix-ag.uni-kl.de/~bloch/acng/;
     license = licenses.gpl2;
+    platforms = platforms.linux;
     maintainers = [ maintainers.makefu ];
   };
 }

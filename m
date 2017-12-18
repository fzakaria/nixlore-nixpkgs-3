From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mpv: build against libva version 1
Date: Mon, 18 Dec 2017 08:08:24 +0000
Message-ID: <32796.patch.90ae1c657c1d@nixpkgs.nixlore.dev>
In-Reply-To: <32796@nixpkgs.nixlore.dev>
References: <32796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32796/commits/90ae1c657c1d2a4c564b176b5ac758904c453a82
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ac786b419c2..c2c1361d608e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15975,7 +15975,7 @@ with pkgs;
     lua = lua5_1;
     lua5_sockets = lua5_1_sockets;
     youtube-dl = pythonPackages.youtube-dl;
-    libva = libva-full;
+    libva = libva-full_1; # Version > 0.27 should be able to use libva-full (ie v2)
     waylandSupport = stdenv.isLinux;
   };
 

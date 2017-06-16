From: "remche" <remche@remche.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Yade: init at 2017.01a
Date: Fri, 16 Jun 2017 13:57:07 +0000
Message-ID: <26651.patch.9908a39c283a@nixpkgs.nixlore.dev>
In-Reply-To: <26651@nixpkgs.nixlore.dev>
References: <26651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26651/commits/9908a39c283a6acee37ecf09cd6cc605dd626bdd
X-GitHub-Login: remche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/yade/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
index 5af04582ae33..eec68fcb40a2 100644
--- a/pkgs/applications/science/physics/yade/default.nix
+++ b/pkgs/applications/science/physics/yade/default.nix
@@ -112,8 +112,6 @@ in
 
     enableParallelBuilding = true;
 
-    system = builtins.currentSystem;
-
     preConfigure = ''
       cmakeFlags="-DCMAKE_INSTALL_PREFIX=$out -DENABLE_GUI=OFF -DSUFFIX=-${version}"
     '';

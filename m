From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy: enable dbm support in db dependency
Date: Fri, 10 Feb 2017 03:00:11 +0000
Message-ID: <22611.patch.742db3fd84e9@nixpkgs.nixlore.dev>
In-Reply-To: <22611@nixpkgs.nixlore.dev>
References: <22611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22611/commits/742db3fd84e91050f6bec7e44ddc877cc23e792c
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes test breakage introduced by #21049 dca3a4e3f46a76120049aea0f16c6e45b92a6732
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18918b7700f5..a6d60b776c64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5880,6 +5880,7 @@ with pkgs;
   pypy27 = callPackage ../development/interpreters/python/pypy/2.7 {
     self = pypy27;
     python = python27.override{x11Support=true;};
+    db = db.override { dbmSupport = true; };
   };
 
   python2nix = callPackage ../tools/package-management/python2nix { };

From: "Jeff Simpson" <jeff@syncrodoka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Package for dbvisualizer 9.2.5
Date: Thu, 09 Apr 2015 03:10:59 +0000
Message-ID: <7282.patch.f52b93ef39e0@nixpkgs.nixlore.dev>
In-Reply-To: <7282@nixpkgs.nixlore.dev>
References: <7282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7282/commits/f52b93ef39e02f8d6b85a60e5b5e2ebe31aa6ab2
X-GitHub-Login: fooblahblah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 766dd90d25a6..e20e1c048c92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10195,6 +10195,8 @@ let
     inherit (gnome) GConf libglade;
   };
 
+  dbvisualizer = callPackage ../applications/misc/dbvisualizer {};
+  
   dd-agent = callPackage ../tools/networking/dd-agent { inherit (pythonPackages) tornado; };
 
   deadbeef = callPackage ../applications/audio/deadbeef {

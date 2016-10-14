From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Python: change default default: python = python3;
Date: Fri, 14 Oct 2016 18:04:15 +0000
Message-ID: <19554.patch.5cc7569cd4e8@nixpkgs.nixlore.dev>
In-Reply-To: <19554@nixpkgs.nixlore.dev>
References: <19554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19554/commits/5cc7569cd4e8c49ed0e46bd93d018d761f33ffac
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc5620e06e39..997bcd8c468a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5490,7 +5490,7 @@ in
   };
   purePackages = recurseIntoAttrs (callPackage ./pure-packages.nix {});
 
-  python = python2;
+  python = python3;
   python2 = python27;
   python3 = python35;
 
@@ -5500,7 +5500,7 @@ in
   pythonSmall = python.override {x11Support = false;};
 
   # pythonPackages further below, but assigned here because they need to be in sync
-  pythonPackages = python2Packages;
+  pythonPackages = python3Packages;
   python2Packages = python27Packages;
   python3Packages = python35Packages;
 

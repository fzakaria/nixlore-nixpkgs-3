From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@andre-bubel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udiskie: build for python 3 by default
Date: Sat, 28 Oct 2017 10:27:49 +0000
Message-ID: <30886.patch.937fe662580d@nixpkgs.nixlore.dev>
In-Reply-To: <30886@nixpkgs.nixlore.dev>
References: <30886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30886/commits/937fe662580d9d71023bbc0e7fd4391ea27eb533
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b219f6be7c7..4ee8ee451176 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16385,7 +16385,9 @@ with pkgs;
 
   udevil = callPackage ../applications/misc/udevil {};
 
-  udiskie = callPackage ../applications/misc/udiskie { };
+  udiskie = callPackage ../applications/misc/udiskie {
+    pythonPackages = python3Packages;
+  };
 
   sakura = callPackage ../applications/misc/sakura {
     vte = gnome3.vte;

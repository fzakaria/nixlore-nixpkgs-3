From: "Luke Gorrie" <luke@snabb.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] launcher is obsolete
Date: Thu, 20 Apr 2017 12:47:01 +0000
Message-ID: <25058.patch.a753155a3026@nixpkgs.nixlore.dev>
In-Reply-To: <25058@nixpkgs.nixlore.dev>
References: <25058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25058/commits/a753155a30264027b07dee5858b2a1d624ed0fcf
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pharo/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
index 43760ab015c1..e2bed9160761 100644
--- a/pkgs/development/pharo/default.nix
+++ b/pkgs/development/pharo/default.nix
@@ -7,12 +7,8 @@ let
   spurvm = vms_x86.spur;
   spur64vm = if stdenv.is64bit then vms_x64.spur else "none";
   wrapper  = callPackage ./wrapper { inherit cogvm spurvm spur64vm; };
-  launcher = callPackage ./launcher { pharo-vm = wrapper;};
   images = callPackage ./images { pharo-vm = wrapper; };
 in
     
-{
-  pharo          = wrapper;
-  pharo-launcher = launcher;
-} // images
+{ vm = wrapper; } // images
 

From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: build initrd and modules tree locally
Date: Tue, 24 Sep 2019 21:32:25 +0000
Message-ID: <69386.patch.f1426eef1488@nixpkgs.nixlore.dev>
In-Reply-To: <69386@nixpkgs.nixlore.dev>
References: <69386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69386/commits/f1426eef1488deaf85319db942e6d85dcca3e324
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/make-initrd.nix     | 2 ++
 pkgs/build-support/kernel/modules-closure.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/build-support/kernel/make-initrd.nix b/pkgs/build-support/kernel/make-initrd.nix
index 7a5642e565de..9bfb0d09e691 100644
--- a/pkgs/build-support/kernel/make-initrd.nix
+++ b/pkgs/build-support/kernel/make-initrd.nix
@@ -28,6 +28,8 @@ in stdenv.mkDerivation rec {
 
   builder = ./make-initrd.sh;
 
+  preferLocalBuild = true;
+
   makeUInitrd = stdenv.hostPlatform.platform.kernelTarget == "uImage";
 
   nativeBuildInputs = [ perl cpio ]
diff --git a/pkgs/build-support/kernel/modules-closure.nix b/pkgs/build-support/kernel/modules-closure.nix
index d82e279799ba..8de81ed3b850 100644
--- a/pkgs/build-support/kernel/modules-closure.nix
+++ b/pkgs/build-support/kernel/modules-closure.nix
@@ -9,6 +9,7 @@
 stdenvNoCC.mkDerivation {
   name = kernel.name + "-shrunk";
   builder = ./modules-closure.sh;
+  preferLocalBuild = true;
   nativeBuildInputs = [ nukeReferences kmod ];
   inherit kernel firmware rootModules allowMissing;
   allowedReferences = ["out"];

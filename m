From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] minimal-bootstrap.binutils-static: allow configuring targetPlatform
Date: Fri, 18 Dec 2026 09:11:54 +0000
Message-ID: <604116.patch.e84841acd314@nixpkgs.nixlore.dev>
In-Reply-To: <604116@nixpkgs.nixlore.dev>
References: <604116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604116/commits/e84841acd3141fca3cacadc158a73ffb17292ac3
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix | 2 ++
 pkgs/os-specific/linux/minimal-bootstrap/default.nix         | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
index e6e70e0eae94..783b69a51fd5 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/binutils/static.nix
@@ -2,6 +2,7 @@
   lib,
   buildPlatform,
   hostPlatform,
+  targetPlatform,
   fetchurl,
   bash,
   gcc-buildbuild,
@@ -38,6 +39,7 @@ let
     "--prefix=${placeholder "out"}"
     "--build=${buildPlatform.config}"
     "--host=${hostPlatform.config}"
+    "--target=${targetPlatform.config}"
 
     "--disable-dependency-tracking"
     "--disable-nls"
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index c377cf4d9273..1a980eb9d722 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -65,6 +65,7 @@ lib.makeScope
           gcc = gcc-latest;
           gnumake = gnumake-musl;
           gnutar = gnutar-latest;
+          targetPlatform = hostPlatform;
         };
 
         bison = callPackage ./bison {

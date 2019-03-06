From: "Alexander Kahl" <ak@sodosopa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] policycoreutils: 2.7 -> 2.8
Date: Wed, 06 Mar 2019 15:06:41 +0000
Message-ID: <56965.patch.9f8a3c8a13e3@nixpkgs.nixlore.dev>
In-Reply-To: <56965@nixpkgs.nixlore.dev>
References: <56965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56965/commits/9f8a3c8a13e3a8b4ca43f6c8e3a3e40d41aad051
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/policycoreutils/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/policycoreutils/default.nix b/pkgs/os-specific/linux/policycoreutils/default.nix
index a7cac46ae6a0..277ca35d0eb5 100644
--- a/pkgs/os-specific/linux/policycoreutils/default.nix
+++ b/pkgs/os-specific/linux/policycoreutils/default.nix
@@ -1,13 +1,13 @@
-{ stdenv, fetchurl, gettext, libsepol, libselinux, libsemanage }:
+{ stdenv, fetchurl, gettext, libsepol, libselinux, libsemanage, audit, pam }:
 
 stdenv.mkDerivation rec {
   name = "policycoreutils-${version}";
-  version = "2.7";
+  version = "2.8";
   inherit (libsepol) se_release se_url;
 
   src = fetchurl {
     url = "${se_url}/${se_release}/policycoreutils-${version}.tar.gz";
-    sha256 = "1x742c7lkw30namhkw87yg7z384qzqjz0pvmqs0lk19v6958l6qa";
+    sha256 = "168hph0y2paqn5hvc0ygw9lfxchylmgc7dy2sxxfwyzj6ni56rcq";
   };
 
   postPatch = ''
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ gettext ];
-  buildInputs = [ libsepol libselinux libsemanage ];
+  buildInputs = [ libsepol libselinux libsemanage audit pam ];
 
   preBuild = ''
     makeFlagsArray+=("PREFIX=$out")

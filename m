From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: 1.2.0 -> 1.3.0
Date: Sat, 11 May 2019 14:12:33 +0000
Message-ID: <61297.patch.c8fc54475fca@nixpkgs.nixlore.dev>
In-Reply-To: <61297@nixpkgs.nixlore.dev>
References: <61297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61297/commits/c8fc54475fca70856a818cd32eb3bf9b0cc962bc
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/applications/virtualization/podman/conmon.nix  | 6 +++---
 pkgs/applications/virtualization/podman/default.nix | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/virtualization/podman/conmon.nix b/pkgs/applications/virtualization/podman/conmon.nix
index 7ddfc2ebab06..7b982bf58632 100644
--- a/pkgs/applications/virtualization/podman/conmon.nix
+++ b/pkgs/applications/virtualization/podman/conmon.nix
@@ -4,13 +4,13 @@ with lib;
 
 stdenv.mkDerivation rec {
   name = "conmon-${version}";
-  version = "unstable-2019-03-19";
-  rev = "84c860029893e2e2dd71d62231f009c9dcd3c0b4";
+  version = "unstable-2019-04-17";
+  rev = "c150bb3474d7575323e245d26c7edad58555de79";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "conmon";
-    sha256 = "1ydidl3s7s5rfwk9gx0k80nxcixlilxw61g7x0vqsdy3mkylysv5";
+    sha256 = "1cjxlbkbf1pz2jyn1gflga69c025p1qgb5lfq9pibrxls0zdqza6";
     inherit rev;
   };
 
diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
index 6321be0f0709..fa6e1110fa24 100644
--- a/pkgs/applications/virtualization/podman/default.nix
+++ b/pkgs/applications/virtualization/podman/default.nix
@@ -1,17 +1,17 @@
 { stdenv, fetchFromGitHub, pkgconfig
-, buildGoPackage, gpgme, lvm2, btrfs-progs, libseccomp
+, buildGoPackage, gpgme, lvm2, btrfs-progs, libseccomp, systemd
 , go-md2man
 }:
 
 buildGoPackage rec {
   name = "podman-${version}";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "libpod";
     rev = "v${version}";
-    sha256 = "1nlll4q62w3i897wraj18pdi5cc91b8gmp360pzyqzzjdm9ag7v6";
+    sha256 = "0lxn9ddqhwyl0a4fcr61qvlbww1fcs4q8sqbswya56a34gjsmcf4";
   };
 
   goPackagePath = "github.com/containers/libpod";
@@ -23,7 +23,7 @@ buildGoPackage rec {
   nativeBuildInputs = [ pkgconfig go-md2man ];
 
   buildInputs = [
-    btrfs-progs libseccomp gpgme lvm2
+    btrfs-progs libseccomp gpgme lvm2 systemd
   ];
 
   buildPhase = ''

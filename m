From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] samba: Fixes for build and paths
Date: Sat, 03 Jan 2015 05:27:03 +0000
Message-ID: <5539.patch.3028462d3f70@nixpkgs.nixlore.dev>
In-Reply-To: <5539@nixpkgs.nixlore.dev>
References: <5539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5539/commits/3028462d3f706fd0691435cdb28fcc4338b4bbe4
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix      | 1 +
 pkgs/top-level/all-packages.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 99d88c728a3c..1ecbdf097b3b 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation rec {
     ++ (if glusterfs != null then [ "--enable-glusterfs" ] else [ "--disable-glusterfs" ]) ++ [
     # dynconfig/wscript options
     "--enable-fhs"
+    "--sysconfdir=/etc"
     "--localstatedir=/var"
 
     # buildtools/wafsamba/wscript options
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a87fa321b6d9..3442169dfe1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7902,6 +7902,7 @@ let
     pythonPackages = python2Packages;
     libiconv = if stdenv.isLinux then null else libiconv;
     libgcrypt = libgcrypt_1_6;
+    glusterfs = null; # Broken in the current build
   };
 
   samba = samba4;

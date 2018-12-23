From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udisks1: drop lvm2 support
Date: Sun, 23 Dec 2018 23:53:28 +0000
Message-ID: <52746.patch.7ed850ce4f64@nixpkgs.nixlore.dev>
In-Reply-To: <52746@nixpkgs.nixlore.dev>
References: <52746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52746/commits/7ed850ce4f643e3a8259d9c8aac18660ac2cc063
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent lvm2 upgrade broke the build. According to fedora, upstream reccomends
against using lvm2 support.

Note, we need lvm2 as a dependency as it contains devmapper.
---
 pkgs/os-specific/linux/udisks/1-default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/udisks/1-default.nix b/pkgs/os-specific/linux/udisks/1-default.nix
index d48c21f6b52a..59ae1b1c5cd5 100644
--- a/pkgs/os-specific/linux/udisks/1-default.nix
+++ b/pkgs/os-specific/linux/udisks/1-default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkgconfig ];
 
-  configureFlags = [ "--localstatedir=/var" "--enable-lvm2" ];
+  configureFlags = [ "--localstatedir=/var" ];
 
   meta = with stdenv.lib; {
     homepage = http://www.freedesktop.org/wiki/Software/udisks;

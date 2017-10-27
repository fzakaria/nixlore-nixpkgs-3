From: "Lengyel Balazs" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt-python: 3.6.0 -> 3.8.0
Date: Fri, 27 Oct 2017 13:17:37 +0000
Message-ID: <30862.patch.16080daf180f@nixpkgs.nixlore.dev>
In-Reply-To: <30862@nixpkgs.nixlore.dev>
References: <30862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30862/commits/16080daf180fe0c9fbf12b49420a48d3fc0a0c9a
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed build, as assert in pkgs/top-level/python-packages was failing
due to version mismatch between libvirt{,-python}
---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1bbee9a7ea4b..5987c77b01cb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23982,13 +23982,13 @@ EOF
   };
 
   libvirt = let
-    version = "3.6.0";
+    version = "3.8.0";
   in assert version == pkgs.libvirt.version; pkgs.stdenv.mkDerivation rec {
     name = "libvirt-python-${version}";
 
     src = pkgs.fetchurl {
       url = "http://libvirt.org/sources/python/${name}.tar.gz";
-      sha256 = "1l0s9cx38qb6x5xj32r531xap11m93c3gag30idj8fzkn74cpfgc";
+      sha256 = "02spx8kfcsnqwsshd7bk2plyic2lbpwzg16sf3csh0avck5akjsz";
     };
 
     nativeBuildInputs = [ pkgs.pkgconfig ];

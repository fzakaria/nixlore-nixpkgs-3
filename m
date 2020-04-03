From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] uhd: Remove orc unneeded dep
Date: Fri, 03 Apr 2020 11:56:48 +0000
Message-ID: <84183.patch.c9fb957065dc@nixpkgs.nixlore.dev>
In-Reply-To: <84183@nixpkgs.nixlore.dev>
References: <84183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84183/commits/c9fb957065dc2253d5b90a602639aecb293087e9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/uhd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
index d289e7e3c71a..1fcb0e28031f 100644
--- a/pkgs/applications/radio/uhd/default.nix
+++ b/pkgs/applications/radio/uhd/default.nix
@@ -4,7 +4,6 @@
 , cmake
 , pkgconfig
 , python
-, orc
 , libusb1
 , boost
 }:
@@ -49,7 +48,6 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     (python.withPackages (ps: with ps; [ Mako six requests ]))
-    orc
     libusb1
     boost
   ];

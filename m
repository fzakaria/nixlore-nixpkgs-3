From: "Sander Hollaar" <git@humilis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sky: change
Date: Thu, 13 Feb 2020 14:19:12 +0000
Message-ID: <80022.patch.5b4f48ffb127@nixpkgs.nixlore.dev>
In-Reply-To: <80022@nixpkgs.nixlore.dev>
References: <80022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80022/commits/5b4f48ffb1274af1f8ff89436a9588863e994150
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update from 2.1.7369 to 2.1.7520 to resolve 404 on 2.1.7369 .deb
---
 .../networking/instant-messengers/sky/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
index cdc176be65b0..640bbffab8e2 100644
--- a/pkgs/applications/networking/instant-messengers/sky/default.nix
+++ b/pkgs/applications/networking/instant-messengers/sky/default.nix
@@ -16,14 +16,14 @@
   });
 in
 stdenv.mkDerivation rec {
-  version_major = "2.1.7369";
+  version_major = "2.1.7520";
   version_minor = "1";
   version = version_major + "." + version_minor;
   pname = "sky";
   unpackCmd = "ar x $curSrc; tar -xf data.tar.xz";
   src = fetchurl {
     url = "https://tel.red/repos/ubuntu/pool/non-free/sky_${version_major + "-" + version_minor}ubuntu+xenial_amd64.deb";
-    sha256 = "0b3j90km3rp5bgaklxw881g0gcy09mqzbhjdfrq4s2np026ql3d9";
+    sha256 = "078gdk4dbw7aqfrrc5xlhhzpiy3br8wpn0mbfbqfxrnbpgn5ya2w";
   };
   buildInputs = [ 
     file

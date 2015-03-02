From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] handbrake: fix download URL
Date: Mon, 02 Mar 2015 08:17:09 +0000
Message-ID: <6626.patch.d6d7876cfbce@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/d6d7876cfbce5b08060be37bbc99c15735f64b46
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 04d410cc4d21881da49ca3e52e292aec2b5da38e)
---
 pkgs/applications/video/handbrake/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index 297da6738ee4..be10cc7744a5 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -52,8 +52,7 @@ stdenv.mkDerivation rec {
 
 
   src = fetchurl {
-    name = "HandBrake-${version}.tar.bz2";
-    url = "http://handbrake.fr/rotation.php?file=HandBrake-${version}.tar.bz2";
+    url = "http://download.handbrake.fr/releases/${version}/HandBrake-${version}.tar.bz2";
     sha256 = "1crmm1c32vx60jfl2bqzg59q4qqx6m83b08snp7h1njc21sdf7d7";
   };
 

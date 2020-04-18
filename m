From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa-glu: use HTTPS instead of FTP
Date: Sat, 18 Apr 2020 02:59:26 +0000
Message-ID: <85477.patch.2f7a26da95fb@nixpkgs.nixlore.dev>
In-Reply-To: <85477@nixpkgs.nixlore.dev>
References: <85477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85477/commits/2f7a26da95fb41c81a4913a7d1cbd9c7020a9714
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTP is often blocked by firewalls and is generally slower and less secure than HTTPS.

No change to `src` hash.

(cherry picked from commit ba8c11651963c0182658d5ad9cfd70b24c4f64d2)
---
 pkgs/development/libraries/mesa-glu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa-glu/default.nix b/pkgs/development/libraries/mesa-glu/default.nix
index dd2091c8a796..bc0832d17ea9 100644
--- a/pkgs/development/libraries/mesa-glu/default.nix
+++ b/pkgs/development/libraries/mesa-glu/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "9.0.1";
 
   src = fetchurl {
-    url = "ftp://ftp.freedesktop.org/pub/mesa/${pname}/${pname}-${version}.tar.xz";
+    url = "https://mesa.freedesktop.org/archive/${pname}/${pname}-${version}.tar.xz";
     sha256 = "1g2m634p73mixkzv1qz1d0flwm390ydi41bwmchiqvdssqnlqnpv";
   };
 

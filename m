From: "Matthieu Coudron" <coudron@iij.ad.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use pname
Date: Mon, 15 Jul 2019 23:46:11 +0000
Message-ID: <64848.patch.12e614c419e8@nixpkgs.nixlore.dev>
In-Reply-To: <64848@nixpkgs.nixlore.dev>
References: <64848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64848/commits/12e614c419e8b412fdf8e4f4e9d4f6a8d3daf840
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/matomo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
index b79d390a7e0e..9c1e01745a8d 100644
--- a/pkgs/servers/web-apps/matomo/default.nix
+++ b/pkgs/servers/web-apps/matomo/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, makeWrapper, php }:
 
 stdenv.mkDerivation rec {
-  name = "matomo-${version}";
+  pname = "matomo";
   version = "3.10.0";
 
   src = fetchurl {

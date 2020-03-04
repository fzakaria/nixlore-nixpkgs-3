From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rambox-pro: 1.2.2 -> 1.3.0
Date: Wed, 04 Mar 2020 04:27:49 +0000
Message-ID: <81685.patch.0ed977b2363d@nixpkgs.nixlore.dev>
In-Reply-To: <81685@nixpkgs.nixlore.dev>
References: <81685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81685/commits/0ed977b2363d3505c7049366d79c101139043c6a
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 .../networking/instant-messengers/rambox/pro.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
index df4675b04497..494068521a27 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/pro.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "rambox-pro";
-  version = "1.2.2";
+  version = "1.3.0";
 
   dontBuild = true;
   dontStrip = true;
@@ -12,12 +12,12 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.tar.gz";
-    sha256 = "1zzlfk86gzg20qapqz9s8p9vmak8vj1smkwn9yrzs2yisfqh0gpc";
+    sha256 = "1ipyhksni9pvlmkh1s6y8yqcnlv30b6807fwh6awxzf894gg45l5";
   };
 
   installPhase = ''
     mkdir -p $out/bin $out/opt/RamboxPro $out/share/applications
-    asar e resources/app.asar $out/opt/RamboxPro/resources/app.asar.unpacked   
+    asar e resources/app.asar $out/opt/RamboxPro/resources/app.asar.unpacked
     ln -s ${desktopItem}/share/applications/* $out/share/applications
   '';
 

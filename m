From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] wpsoffice: remove outdated substituteInPlace
Date: Tue, 14 Apr 2020 10:04:04 +0000
Message-ID: <85211.patch.042a29f0c2c7@nixpkgs.nixlore.dev>
In-Reply-To: <85211@nixpkgs.nixlore.dev>
References: <85211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85211/commits/042a29f0c2c7405bb53b714f374cacdc0360f18f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/wpsoffice/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
index 76ecdcb8abb8..aa39ea13cd2d 100644
--- a/pkgs/applications/office/wpsoffice/default.nix
+++ b/pkgs/applications/office/wpsoffice/default.nix
@@ -151,8 +151,7 @@ stdenv.mkDerivation rec{
     done
     for i in $out/share/applications/*;do
       substituteInPlace $i \
-        --replace /usr/bin $out/bin \
-        --replace /opt/kingsoft/wps-office $prefix
+        --replace /usr/bin $out/bin
     done
   '';
 

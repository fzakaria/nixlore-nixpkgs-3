From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnumeric: try fixing up build on darwin
Date: Thu, 13 Jun 2019 14:33:55 +0000
Message-ID: <63085.patch.40d689b04ed1@nixpkgs.nixlore.dev>
In-Reply-To: <63085@nixpkgs.nixlore.dev>
References: <63085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63085/commits/40d689b04ed1fba54b231dd812b40660a4455aac
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/gnumeric/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/office/gnumeric/default.nix b/pkgs/applications/office/gnumeric/default.nix
index 5845536e72ed..e5dafb19e2a3 100644
--- a/pkgs/applications/office/gnumeric/default.nix
+++ b/pkgs/applications/office/gnumeric/default.nix
@@ -14,6 +14,8 @@ in stdenv.mkDerivation rec {
     sha256 = "0c8dl1kvnj3g32qy3s92qpqpqfy0in59cx005gjvvzsflahav61h";
   };
 
+  postPatch = "sed '4i#include <math.h>' -i src/numbers.h";
+
   configureFlags = [ "--disable-component" ];
 
   nativeBuildInputs = [ pkgconfig intltool bison itstool wrapGAppsHook ];

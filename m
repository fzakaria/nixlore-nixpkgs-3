From: =?utf-8?q?Johannes_L=C3=B6thberg?= <johannes@kyriasis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inter-ui: refactored to make the fetchzip hash match upstream zip
Date: Mon, 19 Nov 2018 22:01:20 +0000
Message-ID: <50794.patch.7fa4ff0cfda0@nixpkgs.nixlore.dev>
In-Reply-To: <50794@nixpkgs.nixlore.dev>
References: <50794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50794/commits/7fa4ff0cfda006ae9f7c64217428b7a7ee6eb6de
X-GitHub-Login: kyrias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Johannes Löthberg <johannes@kyriasis.com>
---
 pkgs/data/fonts/inter-ui/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/fonts/inter-ui/default.nix b/pkgs/data/fonts/inter-ui/default.nix
index 87eaa9383a7a..e07417f70ce1 100644
--- a/pkgs/data/fonts/inter-ui/default.nix
+++ b/pkgs/data/fonts/inter-ui/default.nix
@@ -1,19 +1,20 @@
 { stdenv, fetchzip }:
 
-let
+stdenv.mkDerivation rec {
   version = "2.5";
-in fetchzip {
   name = "inter-ui-${version}";
 
-  url = "https://github.com/rsms/inter/releases/download/v${version}/Inter-UI-${version}.zip";
+  src = fetchzip {
+    url = "https://github.com/rsms/inter/releases/download/v${version}/Inter-UI-${version}.zip";
+    sha256 = "0m81n89s3miaxfbaa2v2hklffq4kk37kg9rrmb9yjy4zjxqyli1f";
+    stripRoot = false;
+  };
 
-  postFetch = ''
+  installPhase = ''
     mkdir -p $out/share/fonts/opentype
-    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
+    cp 'Inter UI (OTF)'/*.otf $out/share/fonts/opentype
   '';
 
-  sha256 = "1d88y6c9vbjz5siazhavnpfpazfkvpbcbb4pdycbnj03mmx6y07v";
-
   meta = with stdenv.lib; {
     homepage = https://rsms.me/inter/;
     description = "A typeface specially designed for user interfaces";
@@ -22,4 +23,3 @@ in fetchzip {
     maintainers = with maintainers; [ demize ];
   };
 }
-

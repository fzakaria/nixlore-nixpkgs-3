From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] zbar: wrap Qt frontend
Date: Mon, 09 Sep 2019 23:20:17 +0000
Message-ID: <68389.patch.61fdd203d6e4@nixpkgs.nixlore.dev>
In-Reply-To: <68389@nixpkgs.nixlore.dev>
References: <68389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68389/commits/61fdd203d6e4e7e9c4b4b4ba0bfe0036666bc0d1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/zbar/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
index 74503862785f..3574e2697c6c 100644
--- a/pkgs/tools/graphics/zbar/default.nix
+++ b/pkgs/tools/graphics/zbar/default.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
     xmlto
     autoreconfHook
     docbook_xsl
+    qt5.wrapQtAppsHook
   ];
 
   buildInputs = [
@@ -61,6 +62,12 @@ stdenv.mkDerivation rec {
     "--without-qt"
   ];
 
+  dontWrapQtApps = true;
+
+  postFixup = lib.optionalString enableVideo ''
+    wrapQtApp "$out/bin/zbarcam-qt"
+  '';
+
   meta = with lib; {
     description = "Bar code reader";
     longDescription = ''

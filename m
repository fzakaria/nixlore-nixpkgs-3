From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plugin-torture: 2016-07-25 -> 5
Date: Fri, 05 Oct 2018 00:55:13 +0000
Message-ID: <47892.patch.8d40287832ff@nixpkgs.nixlore.dev>
In-Reply-To: <47892@nixpkgs.nixlore.dev>
References: <47892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47892/commits/8d40287832ff8830a6dff1483b4dad31e31f068d
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/plugin-torture/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/plugin-torture/default.nix b/pkgs/applications/audio/plugin-torture/default.nix
index 5529998803cf..f9c8a993a0bc 100644
--- a/pkgs/applications/audio/plugin-torture/default.nix
+++ b/pkgs/applications/audio/plugin-torture/default.nix
@@ -1,14 +1,15 @@
 { stdenv, fetchFromGitHub, boost, ladspaH, lilv, lv2, pkgconfig, serd, sord, sratom }:
 
 stdenv.mkDerivation rec {
-  name = "plugin-torture-${version}";
-  version = "2016-07-25";
+  pname = "plugin-torture";
+  version = "5";
+  name = "${pname}-${version}";
 
   src = fetchFromGitHub {
     owner = "cth103";
-    repo = "plugin-torture";
-    rev = "8b9c43197dca372da6b9c8212224ec86b5f16b4a";
-    sha256 = "1xyhvhm85d9z0kw716cjllrrzksn4s4bw34layg8hf4m5m31sp2p";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1mlgxjsyaz86wm4k32ll2w5nghjffnsdqlm6kjv02a4dpb2bfrih";
   };
 
   nativeBuildInputs = [ pkgconfig ];
@@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp plugin-torture $out/bin/
+    cp ${pname} $out/bin/
     cp find-safe-plugins $out/bin/
   '';
 

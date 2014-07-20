From: "William Roe" <willroe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Install all dirs for logstash
Date: Sun, 20 Jul 2014 15:11:40 +0000
Message-ID: <3323.patch.a5783a977e08@nixpkgs.nixlore.dev>
In-Reply-To: <3323@nixpkgs.nixlore.dev>
References: <3323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3323/commits/a5783a977e0852fa7803810faea623d084818c81
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also only patch shebangs in bin/ directory
---
 pkgs/tools/misc/logstash/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/misc/logstash/default.nix b/pkgs/tools/misc/logstash/default.nix
index 98337f95c18e..a3e56e564411 100644
--- a/pkgs/tools/misc/logstash/default.nix
+++ b/pkgs/tools/misc/logstash/default.nix
@@ -12,9 +12,20 @@ stdenv.mkDerivation rec {
   dontBuild    = true;
   dontPatchELF = true;
   dontStrip    = true;
+  dontPatchShebangs = true;
 
   installPhase = ''
+    ensureDir $out/bin
+    ensureDir $out/vendor
+    ensureDir $out/lib
+    ensureDir $out/locales
+    ensureDir $out/patterns
     cp -a bin $out
+    cp -a vendor $out
+    cp -a lib $out
+    cp -a locales $out
+    cp -a patterns $out
+    patchShebangs $out/bin
   '';
 
   meta = {

From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wakatime: Explicit `checkPhase`
Date: Thu, 21 Dec 2017 11:18:38 +0000
Message-ID: <32935.patch.4be731124287@nixpkgs.nixlore.dev>
In-Reply-To: <32935@nixpkgs.nixlore.dev>
References: <32935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32935/commits/4be731124287df330f187bae090e3d164c92d00b
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual tests write to the filesystem and lead to errors

Related #32244
---
 pkgs/tools/misc/wakatime/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/wakatime/default.nix b/pkgs/tools/misc/wakatime/default.nix
index c1091d47c5a8..db69d934ad05 100644
--- a/pkgs/tools/misc/wakatime/default.nix
+++ b/pkgs/tools/misc/wakatime/default.nix
@@ -1,7 +1,7 @@
 { stdenv, buildPythonApplication, fetchFromGitHub }:
 
 buildPythonApplication rec {
-  name = "wakatime-${version}";
+  pname = "wakatime";
   version = "10.0.1";
 
   src = fetchFromGitHub {
@@ -11,6 +11,10 @@ buildPythonApplication rec {
     sha256 = "1bg8fzd3rdc6na0a7z1d55m2gbnfq6d72mf2jlyzc817r6dr4bfx";
   };
 
+  checkPhase = ''
+    $out/bin/wakatime --version 2>&1 | grep -q "${version}"
+  '';
+
   meta = with stdenv.lib; {
     inherit (src.meta) homepage;
     description = "WakaTime command line interface";

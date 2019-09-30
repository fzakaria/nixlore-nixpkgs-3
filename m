From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] extractNuGet: add unpack/install hooks
Date: Mon, 30 Sep 2019 13:51:02 +0000
Message-ID: <70058.patch.bfee53b98983@nixpkgs.nixlore.dev>
In-Reply-To: <70058@nixpkgs.nixlore.dev>
References: <70058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70058/commits/bfee53b98983cc9c822fb6e112f3fb9abcd3a23c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode-extensions/python/extract-nuget.nix     | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/python/extract-nuget.nix b/pkgs/misc/vscode-extensions/python/extract-nuget.nix
index e4d3b6a0ed1b..9b4c8b62f9f3 100644
--- a/pkgs/misc/vscode-extensions/python/extract-nuget.nix
+++ b/pkgs/misc/vscode-extensions/python/extract-nuget.nix
@@ -1,15 +1,21 @@
 { stdenv, unzip }:
-{ name, version, src, ... }:
+{ name, version, src, ... } @ args:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation ({
   inherit name version src;
 
   buildInputs = [ unzip ];
   dontBuild = true;
-  unpackPhase = "unzip $src";
+  unpackPhase = ''
+    runHook preUnpack
+    unzip $src
+    runHook postUnpack
+  '';
   installPhase = ''
+    runHook preInstall
     mkdir -p "$out"
     chmod -R +w .
     find . -mindepth 1 -maxdepth 1 | xargs cp -a -t "$out"
+    runHook postInstall
   '';
-}
+} // args)

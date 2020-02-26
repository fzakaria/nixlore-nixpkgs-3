From: "Dmitry Bogatov" <KAction@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vale: install styles provided by upstream
Date: Wed, 26 Feb 2020 02:54:15 +0000
Message-ID: <81085.patch.90a4f2d9bac4@nixpkgs.nixlore.dev>
In-Reply-To: <81085@nixpkgs.nixlore.dev>
References: <81085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81085/commits/90a4f2d9bac48b6833f1c952c25d8c606bc159ce
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/vale/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
index c7b06b7e0f6f..96969b0a310a 100644
--- a/pkgs/tools/text/vale/default.nix
+++ b/pkgs/tools/text/vale/default.nix
@@ -5,7 +5,7 @@ buildGoModule rec {
   version = "2.2.2";
 
   subPackages = [ "." ];
-  outputs = ["out" "doc"];
+  outputs = ["out" "doc" "data"];
 
   src = fetchFromGitHub {
     owner  = "errata-ai";
@@ -21,7 +21,9 @@ buildGoModule rec {
   goPackagePath = "github.com/errata-ai/vale";
   postInstall = ''
     mkdir -p $doc/share/doc/vale
+    mkdir -p $data/share/vale
     cp -r docs/* $doc/share/doc/vale
+    cp -r styles $data/share/vale
   '';
 
   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];

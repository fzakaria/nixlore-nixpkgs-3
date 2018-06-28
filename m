From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-review: 0.2.0 -> 0.3.0
Date: Thu, 28 Jun 2018 21:08:48 +0000
Message-ID: <42744.patch.23aeb0d8ed24@nixpkgs.nixlore.dev>
In-Reply-To: <42744@nixpkgs.nixlore.dev>
References: <42744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42744/commits/23aeb0d8ed2403c529118aef3b2f852ecc8364ec
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-review/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix-review/default.nix b/pkgs/tools/package-management/nix-review/default.nix
index 14b234c4dd5a..c216195f54d7 100644
--- a/pkgs/tools/package-management/nix-review/default.nix
+++ b/pkgs/tools/package-management/nix-review/default.nix
@@ -2,24 +2,27 @@
 , python3
 , fetchFromGitHub
 , nix
+, git
 , makeWrapper
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "nix-review";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "nix-review";
     rev = version;
-    sha256 = "138f9m2c8fwpvn3kv5q7845ffi1pjbqxcs44aych4832i0pn6jaf";
+    sha256 = "0dv6hzmfqyhfi6zzjm10nzzqiy2wyfhiksm1cd4fznq0psxaihfj";
   };
 
   buildInputs = [ makeWrapper ];
 
   preFixup = ''
-    wrapProgram $out/bin/nix-review --prefix PATH : ${nix}/bin
+    wrapProgram $out/bin/nix-review --prefix PATH : ${stdenv.lib.makeBinPath [
+      git nix
+    ]}
   '';
 
   meta = with stdenv.lib; {

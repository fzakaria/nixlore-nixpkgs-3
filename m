From: "Dmitry Bogatov" <KAction@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vale: install documentation into $doc output
Date: Wed, 26 Feb 2020 02:54:14 +0000
Message-ID: <81085.patch.589fb6b3744a@nixpkgs.nixlore.dev>
In-Reply-To: <81085@nixpkgs.nixlore.dev>
References: <81085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81085/commits/589fb6b3744ac64e4d67ae14beb10a456d59f0bd
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/vale/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
index 0e4166a7bd55..c7b06b7e0f6f 100644
--- a/pkgs/tools/text/vale/default.nix
+++ b/pkgs/tools/text/vale/default.nix
@@ -5,6 +5,7 @@ buildGoModule rec {
   version = "2.2.2";
 
   subPackages = [ "." ];
+  outputs = ["out" "doc"];
 
   src = fetchFromGitHub {
     owner  = "errata-ai";
@@ -18,6 +19,10 @@ buildGoModule rec {
   vendorSha256 = "150pvy94vfjvn74d63az917szixw1nhl60y1adixg8xqpcjnv9hj";
 
   goPackagePath = "github.com/errata-ai/vale";
+  postInstall = ''
+    mkdir -p $doc/share/doc/vale
+    cp -r docs/* $doc/share/doc/vale
+  '';
 
   buildFlagsArray = [ "-ldflags=-s -w -X main.version=${version}" ];
 

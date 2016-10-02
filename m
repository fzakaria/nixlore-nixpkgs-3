From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] udpt: run postInstall for strip and so on
Date: Sun, 02 Oct 2016 20:15:23 +0000
Message-ID: <19171.patch.5b0d51158fcc@nixpkgs.nixlore.dev>
In-Reply-To: <19171@nixpkgs.nixlore.dev>
References: <19171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19171/commits/5b0d51158fcc4a60edfa2e92f1333d3d4ce0797e
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, the resulting binary is unstripped.
---
 pkgs/servers/udpt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/udpt/default.nix b/pkgs/servers/udpt/default.nix
index 4fc4ccff177e..95c34092be91 100644
--- a/pkgs/servers/udpt/default.nix
+++ b/pkgs/servers/udpt/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin $out/etc/
     cp udpt $out/bin
     cp udpt.conf $out/etc/
+    runHook postInstall
   '';
 
   meta = {

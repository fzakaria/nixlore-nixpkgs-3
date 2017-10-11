From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] adding wrapper for NIX_PATH
Date: Wed, 11 Oct 2017 22:14:54 +0000
Message-ID: <30330.patch.8d0677599457@nixpkgs.nixlore.dev>
In-Reply-To: <30330@nixpkgs.nixlore.dev>
References: <30330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30330/commits/8d0677599457bd84df184048b8edee05e72511e1
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/home-manager/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/home-manager/default.nix b/pkgs/applications/misc/home-manager/default.nix
index 8a2599a51683..eda03762ac56 100644
--- a/pkgs/applications/misc/home-manager/default.nix
+++ b/pkgs/applications/misc/home-manager/default.nix
@@ -24,6 +24,7 @@ pkgs.stdenv.mkDerivation rec{
     rev="7e6f3364bcf0a0ec838aa4853f550a9a7b5ed027";
     sha256="04wl0jpha19fsnyc5a8y4pkss9by468k0i5w5bjswnaz792yji6v";
   };
+  buildInputs=[pkgs.makeWrapper];
   phases = [ "installPhase" ];
 
   installPhase = let
@@ -38,6 +39,8 @@ pkgs.stdenv.mkDerivation rec{
       --subst-var-by less "${pkgs.less}" \
       --subst-var-by MODULES_PATH '${modulesPathStr}' \
       --subst-var-by HOME_MANAGER_EXPR_PATH "${dot}.nix"
+
+    wrapProgram $out/bin/home-manager --prefix NIX_PATH : home-manager=${src}/modules
   '';
 
   meta = with pkgs.stdenv.lib; {

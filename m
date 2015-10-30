From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: stringi: fix broken configure on darwin
Date: Fri, 30 Oct 2015 07:32:19 +0000
Message-ID: <10711.patch.bf5e3355e6e4@nixpkgs.nixlore.dev>
In-Reply-To: <10711@nixpkgs.nixlore.dev>
References: <10711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10711/commits/bf5e3355e6e44c9e72909a12937de897b14a8f13
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 0b0bf4871ac7..99f0ae2c20e4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2159,6 +2159,9 @@ let
 
   otherOverrides = old: new: {
     stringi = old.stringi.overrideDerivation (attrs: {
+      preConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
+        substituteInPlace configure --replace "CPP_OK=0" "CPP_OK=1"
+      '';
       postInstall = let
         icuName = "icudt52l";
         icuSrc = pkgs.fetchzip {

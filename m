From: "Matthew Sackman" <matthew@rabbitmq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] Remove unneeded inherits.
Date: Fri, 28 Feb 2014 15:49:45 +0000
Message-ID: <1852.patch.787ea3b44354@nixpkgs.nixlore.dev>
In-Reply-To: <1852@nixpkgs.nixlore.dev>
References: <1852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1852/commits/787ea3b44354ea973852999b90cc432264d3fdda
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/serfdom/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/serfdom/default.nix b/pkgs/servers/serfdom/default.nix
index d59cdc736e31..13c878888e29 100644
--- a/pkgs/servers/serfdom/default.nix
+++ b/pkgs/servers/serfdom/default.nix
@@ -1,7 +1,6 @@
 { stdenv, fetchurl, fetchgit, go, lib }:
 
 let
-  inherit (builtins) attrNames listToAttrs getAttr;
   goDeps = [
     {
       dir    = "github.com/hashicorp";

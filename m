From: "Cedric Cellier" <rixed@happyleptic.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-syslog: fix missing cmxa file
Date: Wed, 27 Mar 2019 12:37:26 +0000
Message-ID: <58435.patch.b3876e522ebd@nixpkgs.nixlore.dev>
In-Reply-To: <58435@nixpkgs.nixlore.dev>
References: <58435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58435/commits/b3876e522ebdc7c65789752cbc98b13e9d55ec28
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makefile does not produce native library by default.
---
 pkgs/development/ocaml-modules/syslog/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/syslog/default.nix b/pkgs/development/ocaml-modules/syslog/default.nix
index e8eabcf43b30..117277fe1b6e 100644
--- a/pkgs/development/ocaml-modules/syslog/default.nix
+++ b/pkgs/development/ocaml-modules/syslog/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ocaml findlib ];
 
+  buildFlags = [ "all" "opt" ];
+
   createFindlibDestdir = true;
 
   meta = with stdenv.lib; {

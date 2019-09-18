From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_rpc: init at 5.9.0
Date: Wed, 18 Sep 2019 05:50:50 +0000
Message-ID: <68958.c532529745@nixpkgs.nixlore.dev>
In-Reply-To: <68958@nixpkgs.nixlore.dev>
References: <68958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68958#issuecomment-532529745
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build inputs you’ve listed look strange. Here is a possible patch:

~~~
--- a/pkgs/development/ocaml-modules/ppx_deriving_rpc/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_rpc/default.nix
@@ -1,15 +1,15 @@
-{ stdenv, buildDunePackage, rpclib, rresult, result, ppxfind, ppx_tools, ppx_deriving, cppo }:
+{ lib, buildDunePackage, rpclib, ppxfind, ppx_deriving, cppo }:
 
 buildDunePackage rec {
   pname = "ppx_deriving_rpc";
 
   inherit (rpclib) version src;
 
-  buildInputs = [ rpclib ppx_tools ppx_deriving ppxfind cppo ];
+  buildInputs = [ ppxfind cppo ];
 
-  propagatedBuildInputs = [ result rresult ];
+  propagatedBuildInputs = [ rpclib ppx_deriving ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = "https://github.com/mirage/ocaml-rpc";
     description = "Ppx deriver for ocaml-rpc";
     license = licenses.isc;
~~~

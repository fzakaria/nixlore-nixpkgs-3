From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_ocamlPackages.fmt:_0.8.5_=E2=86=92_0.8.6?=
Date: Fri, 10 Apr 2020 16:29:14 +0000
Message-ID: <84883.rc406834954@nixpkgs.nixlore.dev>
In-Reply-To: <84883.patch.8e0d02c073c1@nixpkgs.nixlore.dev>
References: <84883@nixpkgs.nixlore.dev> <84883.patch.8e0d02c073c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84883#discussion_r406834954
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_blob/default.nix b/pkgs/development/ocaml-modules/ppx_blob/default.nix
> @@ -9,10 +9,11 @@ buildDunePackage rec {
> [...]
> -  doCheck = true;
> +  checkInputs = lib.optional doCheck alcotest;
> +  buildInputs = [ ocaml-migrate-parsetree ];
> +  doCheck = lib.versionAtLeast ocaml.version "4.03";
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      homepage = https://github.com/johnwhitington/ppx_blob;

Per https://github.com/NixOS/rfcs/pull/45, unquoted URLs are deprecated, so we're slowly cleaning them up as we go.  (Same for the `src` URL above.)

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: PYTHONPATH and wrapper updates
Date: Sun, 23 Sep 2018 07:43:38 +0000
Message-ID: <47188.rc219690957@nixpkgs.nixlore.dev>
In-Reply-To: <47188.rc219690947@nixpkgs.nixlore.dev>
References: <47188@nixpkgs.nixlore.dev> <47188.rc219690947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47188#discussion_r219690957
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/wrapper.nix b/pkgs/applications/misc/gnuradio/wrapper.nix
> @@ -1,10 +1,18 @@
> -{ stdenv, gnuradio, makeWrapper, python, extraPackages ? [] }:
> +{ stdenv, buildEnv, pythonPackages, gnuradio, makeWrapper, python, extraPackages ? [] }:
>  
>  with { inherit (stdenv.lib) appendToName makeSearchPath; };
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Is it possible (does it make sense) to use `toPythonModule` on the gnuradio modules?

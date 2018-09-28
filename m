From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: PYTHONPATH and wrapper updates
Date: Fri, 28 Sep 2018 19:16:30 +0000
Message-ID: <47188.rc221355518@nixpkgs.nixlore.dev>
In-Reply-To: <47188.rc219690947@nixpkgs.nixlore.dev>
References: <47188@nixpkgs.nixlore.dev> <47188.rc219690947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47188#discussion_r221355518
X-GitHub-Login: tomberek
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

@FRidh do you suggest modifying python.buildEnv?

What is next? 

We should also bump versions to v3.7.13.4 ( #47491  )

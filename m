From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: unset AS for aarch32 as well
Date: Sat, 02 May 2020 12:52:36 +0000
Message-ID: <86574.rc418955554@nixpkgs.nixlore.dev>
In-Reply-To: <86574.rc418954247@nixpkgs.nixlore.dev>
References: <86574@nixpkgs.nixlore.dev> <86574.rc418954247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86574#discussion_r418955554
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" ];
>  
> -  preConfigure = lib.optionalString (stdenv.buildPlatform.isx86_64 || stdenv.hostPlatform.isi686) ''
> +  preConfigure = lib.optionalString (stdenv.buildPlatform.isx86_64 || stdenv.hostPlatform.isi686 || stdenv.hostPlatform.isAarch32) ''
>      # `AS' is set to the binutils assembler, but we need nasm
>      unset AS
>    '' + lib.optionalString (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isAarch32) ''

Looks like it's not even needed, I've picked this from older tree and didn't notice it was fixed few lines bellow as I didn't get any conflicts :) Good catch!

From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Tue, 21 Apr 2020 15:07:01 +0000
Message-ID: <82694.rc412268448@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc411447647@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc411447647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r412268448
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -64,10 +64,13 @@ stdenv.mkDerivation rec {
>        patchShebangs .
>    '';
>  
> -  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isLinux ''
> +  postPatch = ''
> +    # Fix runnable/extra-files/cpp11.cpp:2:10: fatal error: 'cstddef' file not found
> +    substituteInPlace dmd/test/runnable/cpp11.d --replace " -std=c++11" " -std=c++11 -x c++"

Not sure if I follow.
Seems that `dmd` uses the `CC` env var and that's what gets printed, so shouldn't that test simply look for that same value?

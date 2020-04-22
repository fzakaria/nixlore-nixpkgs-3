From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Wed, 22 Apr 2020 10:32:48 +0000
Message-ID: <82694.rc412866402@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc411447647@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc411447647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r412866402
X-GitHub-Login: ThomasMader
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

Thanks @Geod24.

@lionello I think you could apply that patch directly with applyPatches/fetchpatch for [1] without waiting for the next release.

[1] https://github.com/dlang/dmd/commit/14547ae37a97678a80a32fea4c76626bbd8595ca.patch

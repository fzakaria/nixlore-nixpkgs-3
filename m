From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: switch to the newer steam-runtime packaging
Date: Fri, 08 May 2020 07:36:26 +0000
Message-ID: <87243.rc421993144@nixpkgs.nixlore.dev>
In-Reply-To: <87243.patch.870954a1da12@nixpkgs.nixlore.dev>
References: <87243@nixpkgs.nixlore.dev> <87243.patch.870954a1da12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87243#discussion_r421993144
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/runtime.nix b/pkgs/games/steam/runtime.nix
> @@ -1,17 +1,25 @@
> [...]
> +  version = "0.20200417.0";
>  
> -in stdenv.mkDerivation {
> -  name = "steam-runtime-2016-08-13";
> -
> -  nativeBuildInputs = [ python2 dpkg stdenv.cc.bintools ];
> +  src =
> +    if steamArch == "amd64" then fetchurl {

I think steamArch might be subtly different now. amd64 now means download the amd64+i386 runtime snapshot because there isn't an x64-only one.

Before, iiuc, the `steam-chrootenv` would go out of its way to get the i386 runtime on amd64 hosts since amd64 didn't already include it. It seems like we can probably simplify that code in `default.nix` for the chrootenv a tiny bit now too!

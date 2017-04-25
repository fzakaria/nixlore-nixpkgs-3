From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Homogenize abc-verifier, dwm, osmctools homepages
Date: Tue, 25 Apr 2017 04:26:58 +0000
Message-ID: <25164.rc113105242@nixpkgs.nixlore.dev>
In-Reply-To: <25164.rc112909402@nixpkgs.nixlore.dev>
References: <25164@nixpkgs.nixlore.dev> <25164.rc112909402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25164#discussion_r113105242
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmctools/default.nix b/pkgs/applications/misc/osmctools/default.nix
> @@ -37,10 +37,10 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Command line tools for transforming Open Street Map files";
> -    homepage = ''
> -      http://wiki.openstreetmap.org/wiki/Osmconvert
> +    homepage = [
> +      https://wiki.openstreetmap.org/wiki/Osmconvert
>        https://wiki.openstreetmap.org/wiki/Osmfilter
> -    '';
> +    ];

Yes, is used when a package has multiple homepages e.g [bridge-utils](https://github.com/NixOS/nixpkgs/blob/3ae7f249dad73ed6debec5733dabb8937debb489/pkgs/os-specific/linux/bridge-utils/default.nix#L25). See also: [avrgcclibc](https://github.com/NixOS/nixpkgs/blob/3ae7f249dad73ed6debec5733dabb8937debb489/pkgs/development/misc/avr-gcc-with-avr-libc/default.nix#L74) [font-droid](https://github.com/NixOS/nixpkgs/blob/3ae7f249dad73ed6debec5733dabb8937debb489/pkgs/data/fonts/droid/default.nix#L55)

Of all the packages in nixpkgs only `osmctools` uses multi-line string

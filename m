From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: TWBT & Lazy Pack
Date: Fri, 06 Jul 2018 14:55:31 +0000
Message-ID: <43081.rc200678810@nixpkgs.nixlore.dev>
In-Reply-To: <43081.patch.5012ce727ab5@nixpkgs.nixlore.dev>
References: <43081@nixpkgs.nixlore.dev> <43081.patch.5012ce727ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43081#discussion_r200678810
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
> @@ -33,40 +34,47 @@ let
>      fi
>    '';
>  
> -in stdenv.mkDerivation rec {
> -  name = "dfhack-${version}";
> +  dfhack = stdenv.mkDerivation rec {

Okay this might be better to leave dfhack as is & create a "wrapper.nix" file to contain the buildEnv stuff.

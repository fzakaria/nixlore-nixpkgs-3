From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: TWBT & Lazy Pack
Date: Fri, 06 Jul 2018 15:05:38 +0000
Message-ID: <43081.rc200681946@nixpkgs.nixlore.dev>
In-Reply-To: <43081.rc200678810@nixpkgs.nixlore.dev>
References: <43081@nixpkgs.nixlore.dev> <43081.rc200678810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43081#discussion_r200681946
X-GitHub-Login: Baughn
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

You're the guy with commit access, but IMO these two derivations are logically grouped, so it should be fine to keep them in the same file. Changes to one may well require changes to the other.

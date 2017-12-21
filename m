From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Thu, 21 Dec 2017 08:19:31 +0000
Message-ID: <32924.rc158217886@nixpkgs.nixlore.dev>
In-Reply-To: <32924.rc158214568@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev> <32924.rc158214568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#discussion_r158217886
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
> @@ -1,38 +1,59 @@
> [...]
> +, withEspeak-ng ? true, espeak-ng, sonic, pcaudiolib
>  , withPico ? true, svox
> +, withIvona ? false, # TODO: , libdumbtts
>  }:
>  
> -stdenv.mkDerivation rec {
> +with lib;
> +buildPythonApplication rec {

But it worked so well :-(.

spd-conf is a python application, and doesn't work after the requested change.
spd-say and speech-dispatcher work with both approaches.

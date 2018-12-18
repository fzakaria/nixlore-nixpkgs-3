From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wine update: 3.20 -> 4.0-rc2
Date: Tue, 18 Dec 2018 18:02:33 +0000
Message-ID: <51341.rc242643505@nixpkgs.nixlore.dev>
In-Reply-To: <51341@nixpkgs.nixlore.dev>
References: <51341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51341#discussion_r242643505
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -7,10 +7,15 @@
> [...]
>  with import ./util.nix { inherit lib; };
>  
> +let configureFlags' = configureFlags ++ [ "--disable-tests" ];
> +in
> +
>  stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
>    builder = buildScript;
>  }) // rec {

It would be cleaner to remove `rec` here and set `configureFlags = [ "--disable-tests" ] ++ configureFlags`.

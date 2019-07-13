From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: init at 0.8.5.0
Date: Sat, 13 Jul 2019 18:26:36 +0000
Message-ID: <64704.rc303214378@nixpkgs.nixlore.dev>
In-Reply-To: <64704.patch.df32807154ad@nixpkgs.nixlore.dev>
References: <64704@nixpkgs.nixlore.dev> <64704.patch.df32807154ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64704#discussion_r303214378
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/spago/default.nix b/pkgs/development/web/spago/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    else ''
> +          chmod u+w $SPAGO
> +          patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath ${libPath} $SPAGO
> +          chmod u-w $SPAGO
> +        '';
> +
> +in pkgs.stdenv.mkDerivation rec {
> +  name = "spago";

this should be `pname` instead of `name`

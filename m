From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Fri, 22 Dec 2017 17:09:51 +0000
Message-ID: <32924.rc158526592@nixpkgs.nixlore.dev>
In-Reply-To: <32924.patch.857a71cbc510@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev> <32924.patch.857a71cbc510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#discussion_r158526592
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
> @@ -1,38 +1,88 @@
> [...]
> +, withOss ? false
> +, withFlite ? true, flite
> +, withFestival ? false # TODO: , festival-freebsoft-utils
> +, withEspeak-ng ? true, espeak-ng, sonic, pcaudiolib
>  , withPico ? true, svox
> +, withIvona ? false # TODO: , libdumbtts
> +, defaultModule ? null
> +, defaultLang ? "en"

I would leave this for a NixOS module. Actually, I would even remove the `defaultModule` argument since `selectedDefaultModule` is more of a bugfix, i intend to send a pull request fixing this upstream.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Fri, 22 Dec 2017 17:05:11 +0000
Message-ID: <32924.rc158526010@nixpkgs.nixlore.dev>
In-Reply-To: <32924.patch.857a71cbc510@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev> <32924.patch.857a71cbc510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#discussion_r158526010
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
> @@ -1,38 +1,88 @@
> [...]
> +, pyxdg
> +, withLibao ? true, libao
> +, withPulse ? false, libpulseaudio
> +, withAlsa ? false, alsaLib
> +, withOss ? false
> +, withFlite ? true, flite
> +, withFestival ? false # TODO: , festival-freebsoft-utils
> +, withEspeak-ng ? true, espeak-ng, sonic, pcaudiolib

Nix calls `espeak-ng` `espeak`, the old one is `espeak-classic`. We should respect the Nix convention here.

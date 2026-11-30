From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Mon, 30 Nov 2026 22:27:15 +0000
Message-ID: <594930.rc4746405430@nixpkgs.nixlore.dev>
In-Reply-To: <594930.patch.01fc2f5db747@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.patch.01fc2f5db747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4746405430
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130222715.G1VHV2KbOTo8_B_3cXtNXHZnKDzObT4LZZL0058S9Fk@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
> +  propagatedBuildInputs = [
> +    aiohttp
>      ghome-foyer-api
>      gpsoauth
>      grpcio
>      requests
> -    simplejson
>      zeroconf

Upstream moved zeroconf to `optional-dependencies`. We also have an equivalent `optional-dependencies` for this, see https://nixos.org/manual/nixpkgs/unstable/#python-optional-dependencies.

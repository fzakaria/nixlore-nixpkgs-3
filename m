From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chiaki, chiaki-ng: run the wrapped nanopb generator directly
Date: Sat, 12 Dec 2026 21:50:41 +0000
Message-ID: <599542.rc4900820515@nixpkgs.nixlore.dev>
In-Reply-To: <599542.r6315655998@nixpkgs.nixlore.dev>
References: <599542@nixpkgs.nixlore.dev> <599542.r6315655998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599542#discussion_r4900820515
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212215041.7dzlpUcTqFTZWsJ646lm2Y7vKrSJW9BBSvy8qi1D740@z>

> diff --git a/pkgs/by-name/na/nanopb/generator.nix b/pkgs/by-name/na/nanopb/generator.nix
> @@ -40,5 +40,9 @@ stdenvNoCC.mkDerivation {
>                       "from nanopb.generator.nanopb_generator import *"

The comment above this `substituteInPlace` (line 36) says the sibling `nanopb_generator.py` "becomes a bash wrapper once wrapped". With this change that's no longer true, so please update the comment, or drop the substitution if it isn't needed any more.

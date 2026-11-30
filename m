From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Mon, 30 Nov 2026 22:35:15 +0000
Message-ID: <594930.rc4746481059@nixpkgs.nixlore.dev>
In-Reply-To: <594930.patch.d954d2039242@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.patch.d954d2039242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4746481059
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130223515.Ozqu2VTmHu16xbUygXvwARu2G6UldKTUHPQGnhV1e7Q@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
>      hatchling
>      hatch-vcs
>    ];
>  
> -  dependencies = [
> +  propagatedBuildInputs = [
> +    aiohttp
>      ghome-foyer-api

Upstream version 2.0.0 requires `ghome-foyer-api>=3.1.0,<4`. We're still on 1.2.3. Is this a problem?

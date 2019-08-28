From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deprecate types.loaOf
Date: Wed, 28 Aug 2019 16:35:57 +0000
Message-ID: <63103.rc318680448@nixpkgs.nixlore.dev>
In-Reply-To: <63103.patch.03309899eb41@nixpkgs.nixlore.dev>
References: <63103@nixpkgs.nixlore.dev> <63103.patch.03309899eb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63103#discussion_r318680448
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -294,34 +294,51 @@ rec {
> [...]
> +              sample = take 3 def.value;
> +              list = concatMapStrings (x: ''{ name = "${x.name or "unnamed"}"; ...} '') sample;
> +              set = concatMapStrings (x: ''${x.name or "unnamed"} = {...}; '') sample;
> +              msg = ''
> +                In file ${def.file}
> +                a list is being assigned to the option config.${option}.
> +                This will soon be an error as type loaOf is deprecated.
> +                See https://git.io/fj2zm for more information.

Is this url persistent? Its shortness worries me

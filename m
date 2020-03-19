From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Thu, 19 Mar 2020 11:43:34 +0000
Message-ID: <82743.rc394966422@nixpkgs.nixlore.dev>
In-Reply-To: <82743.rc394887587@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev> <82743.rc394887587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#discussion_r394966422
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -58,6 +58,18 @@ rec {
>              default = check;
>              description = "Whether to check whether all option definitions have matching declarations.";
>            };
> +
> +          _module.unstructuredType = mkOption {
> +            # Disallow merging for now, but could be implemented nicely with a `types.optionType`
> +            type = types.nullOr (types.uniq types.attrs);

Since this here would be the only use of that type, and possibly nobody needs merging right now, I think it would be fine to leave it at this approximation for now.

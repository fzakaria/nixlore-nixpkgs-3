From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 07 Dec 2022 21:17:44 +0000
Message-ID: <56985.rc1042691000@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r1042691000
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -176,4 +176,214 @@ rec {
> [...]
> +        if path == []
> +          then false
> +          else
> +            let
> +              component = builtins.head path;
> +              restPath = builtins.tail path;
> +            in
> +              if !(builtins.hasAttr component tree)

Revert the logic here. `if not` is a bad, less readable pattern.

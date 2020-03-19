From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Thu, 19 Mar 2020 10:28:01 +0000
Message-ID: <82932.rc394926581@nixpkgs.nixlore.dev>
In-Reply-To: <82932.r377582544@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev> <82932.r377582544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#discussion_r394926581
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -95,17 +94,28 @@ rec {
> [...]
> +    let
> +      snip = v:
> +        if isList v
> +        then noQuotes "[…]" v
> +        else
> +          if isAttrs v
> +          then noQuotes "{…}" v
> +          else v;

the original formatting was more readable to me

From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Thu, 19 Mar 2020 10:23:51 +0000
Message-ID: <82932.rc394924289@nixpkgs.nixlore.dev>
In-Reply-To: <82932.r377582544@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev> <82932.r377582544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#discussion_r394924289
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -152,11 +158,13 @@ rec {
>         => { a = [ 2 3 ]; }
>    */
>    foldAttrs = op: nul: list_of_attrs:
> -    fold (n: a:
> -        fold (name: o:
> -          o // { ${name} = op n.${name} (a.${name} or nul); }
> +    fold (
> +      n: a:

not sure why `n: a:` was pushed to the next line here. to be investigated.

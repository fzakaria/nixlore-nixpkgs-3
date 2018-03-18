From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sun, 18 Mar 2018 07:07:28 +0000
Message-ID: <37252.rc175279246@nixpkgs.nixlore.dev>
In-Reply-To: <37252.patch.b7e4e0ab23b5@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.patch.b7e4e0ab23b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175279246
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types-simple.nix b/lib/types-simple.nix
> @@ -0,0 +1,457 @@
> [...]
> +        ++ lib.mapAttrsToList (n: t: "[${n}: ${describe t}]") opt)
> +      + " }";
> +    check = v:
> +      let reqfs = builtins.attrNames req;
> +          optfs = builtins.attrNames opt;
> +          vfs   = builtins.attrNames v;
> +      in builtins.isAttrs v &&
> +      (if opt == {}

I'd use `intersectAttrs` (especially because it's a primop) here instead of converting to list and use `subtractLists`.

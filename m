From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Mon, 19 Mar 2018 03:55:30 +0000
Message-ID: <37252.rc175326284@nixpkgs.nixlore.dev>
In-Reply-To: <37252.rc175279246@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.rc175279246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175326284
X-GitHub-Login: Profpatsch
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

To check for `then reqfs == vfs` in the line below, I’d have to use `builtins.intersectAttrs v req == req`, which has to do a deep equality check for `req` (or `v` if I turn the arguments around).

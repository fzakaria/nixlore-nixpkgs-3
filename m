From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Mon, 19 Mar 2018 15:10:38 +0000
Message-ID: <37252.rc175469809@nixpkgs.nixlore.dev>
In-Reply-To: <37252.patch.c872eec0c745@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.patch.c872eec0c745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175469809
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/types-simple.nix b/lib/tests/types-simple.nix
> @@ -0,0 +1,243 @@
> [...]
> +    {
> +      "0" = err (attrs unit) 42;
> +      "1".b = err unit { c.d = "x"; };
> +      "2".x = err unit [];
> +    };
> +
> +
> +  # -- Products --

What are "products"? Seems like a pretty strange terminology.

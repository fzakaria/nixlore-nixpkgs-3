From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sun, 18 Mar 2018 10:51:37 +0000
Message-ID: <37252.rc175284686@nixpkgs.nixlore.dev>
In-Reply-To: <37252.rc175279072@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.rc175279072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175284686
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types-simple.nix b/lib/types-simple.nix
> @@ -0,0 +1,457 @@
> [...]
> +    variant = variants.recursive;
> +    extraFields = { inherit each nested; };
> +  };
> +
> +
> +  ## -- TYPES --
> +
> +  # the type with no inhabitants (kind of useless …)

Ah, it’s used in the tests for example: `(list void)` is a type with exactly one inhabitant, `[]`. One wouldn’t believe it, but void is a pretty handy type to have (the description is a bit tongue-in-cheek).

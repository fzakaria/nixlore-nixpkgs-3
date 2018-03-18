From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sun, 18 Mar 2018 07:11:19 +0000
Message-ID: <37252.rc175279401@nixpkgs.nixlore.dev>
In-Reply-To: <37252.patch.b7e4e0ab23b5@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.patch.b7e4e0ab23b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175279401
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types-simple.nix b/lib/types-simple.nix
> @@ -0,0 +1,457 @@
> [...]
> +  # let t = product { foo : string, bar = product { baz = int; }; }
> +  #     def = defaults t; # { foo = ""; bar.baz = 0; };
> +  #     val = { foo = "hello"; };
> +  # in checkType t (defaults t // val)
> +  # or even recursiveUpdate if you want to be naughty.
> +  # Hint: It’s probably better to use `productOpt` instead,
> +  #       but more power to the people.
> +  defaults = t:

Hm, I don't think this has any more benefit to having to specify the defaults directly, especially if it comes to code readability. You need to look up the default here instead of just following the code you're already looking at.

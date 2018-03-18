From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sun, 18 Mar 2018 11:13:41 +0000
Message-ID: <37252.rc175285359@nixpkgs.nixlore.dev>
In-Reply-To: <37252.rc175279401@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev> <37252.rc175279401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#discussion_r175285359
X-GitHub-Login: Profpatsch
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

I implemented that as a crutch for optional fields originally, but `productOpt` kind of replaced it pretty quickly. It might make sense to remove it again, yes.

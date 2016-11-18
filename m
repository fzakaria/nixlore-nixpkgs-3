From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: File generators from Nix Expressions
Date: Fri, 18 Nov 2016 15:10:05 +0000
Message-ID: <20507.rc88673556@nixpkgs.nixlore.dev>
In-Reply-To: <20507.rc88645656@nixpkgs.nixlore.dev>
References: <20507@nixpkgs.nixlore.dev> <20507.rc88645656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20507#discussion_r88673556
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -50,4 +50,18 @@ in
> [...]
> +
> +
> +  /* YAML has been a strict superset of JSON since 1.2, so we
> +    * use toJSON. Before it only had a few differences referring
> +    * to implicit typing rules, so it should work with older
> +    * parsers as well.
> +    */
> +  toYAML = {}@args: toJSON args;

No, it doesn’t. Just the JSON subset.

There are generator functions that are surjective (can produce every config value) and some that are “surjective enough”.
We should really annotate which generators are what, since when you create a module you can leave out the `extraConfig` string option if they are surjective, and probably also if they are “surjective enough“, but not if one might need a config that uses features that can’t be expressed with nix expressions.

As an example: YAML files can have internal cross-references. We can’t create them with our toYAML, **but** we can create _variables_. This effectively creates copies in the final config but is semantically the same as a cross reference. That’s what I mean with “surjective enough”.

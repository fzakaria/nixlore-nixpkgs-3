From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: File generators from Nix Expressions
Date: Mon, 08 Jun 2020 00:53:18 +0000
Message-ID: <20507.rc436419016@nixpkgs.nixlore.dev>
In-Reply-To: <20507.rc436314209@nixpkgs.nixlore.dev>
References: <20507@nixpkgs.nixlore.dev> <20507.rc436314209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20507#discussion_r436419016
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -0,0 +1,72 @@
> [...]
> +      # map input to ini sections
> +      mapAttrsToStringsSep "\n" mkSection attrsOfAttrs;
> +
> +
> +  /* Generates JSON from an arbitrary (non-function) value.
> +    * For more information see the documentation of the builtin.
> +    */
> +  toJSON = {}: builtins.toJSON;

The `to*` functions in this module all share the same interface for uniformity. Having a set of options as first argument means we can extend the options of generators in the future without breaking the interface.

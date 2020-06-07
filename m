From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: File generators from Nix Expressions
Date: Sun, 07 Jun 2020 01:06:24 +0000
Message-ID: <20507.rc436314209@nixpkgs.nixlore.dev>
In-Reply-To: <20507.patch.53fc7b8272cf@nixpkgs.nixlore.dev>
References: <20507@nixpkgs.nixlore.dev> <20507.patch.53fc7b8272cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20507#discussion_r436314209
X-GitHub-Login: dasJ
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

Why this `{}:`? Wouldn't it be a lot easier without?

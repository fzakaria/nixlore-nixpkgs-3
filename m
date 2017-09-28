From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Thu, 28 Sep 2017 22:40:58 +0000
Message-ID: <27319.rc141753373@nixpkgs.nixlore.dev>
In-Reply-To: <27319.patch.05f9db601abd@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev> <27319.patch.05f9db601abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#discussion_r141753373
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -50,10 +50,50 @@ rec {
> [...]
> +
> +        override = newArgs: overridePackage (_: self: super: {
> +          args = super.args //
> +            (if builtins.isFunction newArgs then newArgs super.args else newArgs);
> +        });
> +      };
> +
> +  in lib.makeExtensibleWithInterface (x: o: interface (addOverrideFuncs x o) o) (output: self: {

`attribute 'makeExtensibleWithInterface' missing, at ~/nixpkgs/lib/customisation.nix:84:6`

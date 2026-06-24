From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Wed, 24 Jun 2026 21:29:43 +0000
Message-ID: <533770.rc3470437622@nixpkgs.nixlore.dev>
In-Reply-To: <533770.patch.4d5935f2c3c2@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.patch.4d5935f2c3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r3470437622
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260624212943.nzgZfH3WcRZmgo3O6VWd8UIL1xRNeWgWXs8Z83Tzh8M@z>

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -372,10 +372,104 @@ rec {
> [...]
> +      strict = derivationStrict drvAttrs;
> +      commonAttrs =
> +        drvAttrs
> +        // (
> +          if !drvAttrs ? outputs || outputs == defaultOutputs then
> +            {
> +              out = mkOutput "out";
> +            }

I think we can do better here: when there’s only one output, `commonAttrs` and `mkOutput "out"` should be functionally equivalent. We could set `outputSpecified` in `commonAttrs`, or just leave it out.

Though the caveat is using `overrideAttrs` to add a new default output to a single‐output package…

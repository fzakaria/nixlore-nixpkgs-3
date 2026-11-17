From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Tue, 17 Nov 2026 14:03:38 +0000
Message-ID: <533770.rc4600629737@nixpkgs.nixlore.dev>
In-Reply-To: <533770.patch.4d5935f2c3c2@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.patch.4d5935f2c3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r4600629737
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117140338.Vwe4cuUmLzB7elnNvCs_fuseXbDDE1itJVqKTJNcuC8@z>

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -377,10 +377,104 @@ rec {
> [...]
> +      ...
> +    }:
> +    let
> +      strict = derivationStrict drvAttrs;
> +      commonAttrs =
> +        drvAttrs
> +        // (
> +          if !drvAttrs ? outputs || outputs == defaultOutputs then

I think this is redundant.

```suggestion
          if outputs == defaultOutputs then
```

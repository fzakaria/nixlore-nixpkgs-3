From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Thu, 17 Dec 2026 08:35:29 +0000
Message-ID: <553735.rc4959354905@nixpkgs.nixlore.dev>
In-Reply-To: <553735.patch.aa7ecfa52eaf@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev> <553735.patch.aa7ecfa52eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#discussion_r4959354905
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -47,6 +47,46 @@ let
> [...]
> +      name,
> +    }:
> +    lib.mkOption {
> +      inherit default;
> +      example = !default;
> +      description = "Whether to enable ${name}.";
> +      type = lib.types.bool;
> +    };

Who is actually supposed to be able to make sense of `mkToggleOption`? It brings a light switch to mind, but that’s not what the method does. After all, you wouldn’t write:
```
programs.sway.enable = mkToggleOption;
```
Only to write somewhere else in the code:
```
programs.sway.enable.toggle;
```

That's how a toggle is expected to work in programming. That's not the case here. This will only leed to confusion. Please rename it into `mkBoolOption`. This would be far more descriptional. To be fair, others have already said that, too.

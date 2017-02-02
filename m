From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Thu, 02 Feb 2017 23:18:05 +0000
Message-ID: <21875.rc99244585@nixpkgs.nixlore.dev>
In-Reply-To: <21875.rc99019999@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev> <21875.rc99019999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#discussion_r99244585
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -115,6 +115,11 @@ set -- config.enable ./declare-enable.nix ./define-enable.nix ./define-loaOfSub-
>  checkConfigError 'The option .* defined in .* does not exist.' "$@"
>  checkConfigOutput "true" "$@" ./define-module-check.nix
>  
> +# Check coerced value.
> +checkConfigOutput "\"42\"" config.value ./declare-coerced-value.nix
> +checkConfigOutput "\"24\"" config.value ./declare-coerced-value.nix ./define-value-string.nix
> +checkConfigError 'The option value .* in .* is not a coercedTo.' config.value ./declare-coerced-value.nix ./define-value-list.nix

That sounds good, and unrelated to the current patch as well, why I suggested to make a follow-up patch ;)

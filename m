From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:33 +0000
Message-ID: <553364.rc5081179791@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585160569@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585160569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081179791
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022933.EtPr8YEZW7FYU0clIwvQrdEWnzBKCYkF26TIaKCw1XU@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +
> +    # Inputs
>  
> -        subOptions =
> +    `mode` (optional, default `"input"`)
> +
> +    : When `"input"`, only options without defaults are marked in `required`.
> +      When `"output"`, all evaluated options are marked in `required`.

yeah static `required` definitely can't know about `mkIf config.services.foo.enable` without evaluating nix expressions, so `mode = "input"` is just a best-effort heuristic based on whether an option has a default

handling conditional requiredness across arbitrary nixos modules feels out of scope for `lib/options.nix` (and as you noted hits the halting problem in general), though documenting that caveat in `optionToDoc'` makes sense

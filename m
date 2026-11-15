From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 21:42:07 +0000
Message-ID: <553364.rc4580362347@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580362347
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115214207.J-ma_lZemyvGXLdLZtwU3QyqeBeZfLy-jc6KEl2mBPY@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +    with configurable schema generation parameters.
> +
> +    # Inputs
>  
> -        subOptions =
> +    `mode` (optional, default `"input"`)
> +
> +    : When `"input"`, only options without defaults are marked in `required`.

maybe add a test for this using a type with [implicit defaults](https://github.com/NixOS/nixpkgs/pull/500104)

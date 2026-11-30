From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Mon, 30 Nov 2026 22:36:21 +0000
Message-ID: <594930.rc4746491585@nixpkgs.nixlore.dev>
In-Reply-To: <594930.patch.01fc2f5db747@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.patch.01fc2f5db747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4746491585
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130223621.eRCPVMhGrL1idi06TUlCwWz04CNr3-heOa94rUzzIfI@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
>      "glocaltokens.scanner"
>    ];
>  
>    meta = {
>      description = "Library to extract google home devices local authentication tokens from google servers";
>      homepage = "https://github.com/leikoilja/glocaltokens";
> -    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/${src.tag}";
> +    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/${finalAttrs.src.tag}";
```

We can keep `src.tag` via `finalAttrs.src.tag`.

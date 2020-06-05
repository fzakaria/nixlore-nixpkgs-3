From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Fri, 05 Jun 2020 15:14:21 +0000
Message-ID: <75164.rc435988359@nixpkgs.nixlore.dev>
In-Reply-To: <75164.patch.c1b8f44944fb@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev> <75164.patch.c1b8f44944fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#discussion_r435988359
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -65,6 +73,18 @@ in
> [...]
>        gettext
>        pkgconfig
> +    ]
> +    ++ optionals devMode [
> +      include-what-you-use  # for scripts/check-includes.py
> +      jq                    # jq for scripts/vim-patch.sh -r
> +      doxygen
> +    ];

I'd do:

```suggestion
      # To generate dev docs
      doxygen
      jq                    # jq for scripts/vim-patch.sh -r
    ]
    ++ optionals doCheck [
      include-what-you-use  # for scripts/check-includes.py
    ];
```

I suggest this considering:

- I hope that adding doxygen doesn't mean dev docs are not built and installed unconditionally.
- jq doesn't bother anyone if it'll be there, since it'll most likely won't be referenced in the output.

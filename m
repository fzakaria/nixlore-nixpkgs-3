From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Thu, 04 Jun 2020 20:53:33 +0000
Message-ID: <75164.rc435542466@nixpkgs.nixlore.dev>
In-Reply-To: <75164.patch.c1b8f44944fb@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev> <75164.patch.c1b8f44944fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#discussion_r435542466
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -65,6 +73,18 @@ in
> [...]
> +    ++ optionals devMode [
> +      include-what-you-use  # for scripts/check-includes.py
> +      jq                    # jq for scripts/vim-patch.sh -r
> +      doxygen
> +    ];
> +
> +    # extra programs test via `make functionaltest`
> +    checkInputs = [

This isn't conditional on `devMode`. Is that intentional?

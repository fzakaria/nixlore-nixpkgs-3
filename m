From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] neovim-unwrapped: ease hacking/development
Date: Fri, 05 Jun 2020 23:16:16 +0000
Message-ID: <75164.rc436202985@nixpkgs.nixlore.dev>
In-Reply-To: <75164.rc435542466@nixpkgs.nixlore.dev>
References: <75164@nixpkgs.nixlore.dev> <75164.rc435542466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75164#discussion_r436202985
X-GitHub-Login: teto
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

yes: one can run the functionaltests without the tools necessary to develop on neovim.

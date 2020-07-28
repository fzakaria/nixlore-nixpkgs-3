From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Tue, 28 Jul 2020 12:16:36 +0000
Message-ID: <88110.rc461533575@nixpkgs.nixlore.dev>
In-Reply-To: <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r461533575
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -55,44 +55,89 @@ let
> [...]
>            --replace 'TryExec=nvim' "TryExec=$out/bin/nvim" \
>            --replace 'Name=Neovim' 'Name=WrappedNeovim'
>        ''
>        + optionalString withPython ''
>          makeWrapper ${pythonEnv}/bin/python $out/bin/nvim-python --unset PYTHONPATH
> -      '' + optionalString withPython3 ''
> +      ''
> +      + optionalString withPython3 ''

is that a personal pref or enforced by a linter ?

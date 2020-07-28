From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Tue, 28 Jul 2020 12:14:29 +0000
Message-ID: <88110.rc461532429@nixpkgs.nixlore.dev>
In-Reply-To: <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r461532429
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -55,44 +55,89 @@ let
> [...]
> +  hostprog_check_table = {
> +    node = withNodeJs;
> +    python = withPython;
> +    python3 = withPython3;
> +    ruby = withRuby;
> +  };
> +  ## Here we calculate all of the arguments to `makeWrapper`
> +  # We start with the exectutable itself

`executable`

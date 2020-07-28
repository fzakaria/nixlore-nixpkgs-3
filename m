From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Tue, 28 Jul 2020 12:17:53 +0000
Message-ID: <88110.rc461534241@nixpkgs.nixlore.dev>
In-Reply-To: <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.patch.85f6da6eed93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r461534241
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -55,44 +55,89 @@ let
> [...]
> -      '' + optionalString withPython3 ''
> +      ''
> +      + optionalString withPython3 ''
>          makeWrapper ${python3Env}/bin/python3 $out/bin/nvim-python3 --unset PYTHONPATH
> -      '' + optionalString withRuby ''
> +      ''
> +      + optionalString withRuby ''
>          ln -s ${rubyEnv}/bin/neovim-ruby-host $out/bin/nvim-ruby

I wonder why we need theses symlinks ? we should just set the providers directly to their interpreter.

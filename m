From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Wed, 29 Jul 2020 11:33:37 +0000
Message-ID: <88110.rc462231506@nixpkgs.nixlore.dev>
In-Reply-To: <88110.rc461534241@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev> <88110.rc461534241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#discussion_r462231506
X-GitHub-Login: doronbehar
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

@teto note this line:

https://github.com/doronbehar/nixpkgs/blob/42d6fc768605e059fb39b7ecb00539f800109b63/pkgs/applications/editors/neovim/wrapper.nix#L88

Part of the point of the PR, is to **treat all providers equally** - so the same Nix code would be used to tell the final `makeWrapper` call to use any of those providers. Because we do need to further wrap the python interpreters, (and we don't need that for the ruby interpreters), I decided it'd be best to "expose" these providers via at `$out/bin/nvim-${provider}`. This way they'd be accessible also to non nix configurations for users that might want to refer to e.g `/run/current-system/sw/bin/nvim-python`.

The alternative, would be to introduce another table such as:

https://github.com/doronbehar/nixpkgs/blob/42d6fc768605e059fb39b7ecb00539f800109b63/pkgs/applications/editors/neovim/wrapper.nix#L69-L74

Which will hold the paths to each provider and these will be used in

https://github.com/doronbehar/nixpkgs/blob/42d6fc768605e059fb39b7ecb00539f800109b63/pkgs/applications/editors/neovim/wrapper.nix#L88

I tend to think it'll make the code much more complex for little to no value.

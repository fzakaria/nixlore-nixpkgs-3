From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion package doesn't work on (non-NixOS) Linuxes
Date: Mon, 06 Aug 2018 08:08:53 +0000
Message-ID: <44434.c410624170@nixpkgs.nixlore.dev>
In-Reply-To: <44434@nixpkgs.nixlore.dev>
References: <44434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44434#issuecomment-410624170
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad its mostly working :)

`bash_completion.sh` simply sources this file [`bash_completion`](https://github.com/scop/bash-completion/blob/master/bash_completion). That will set [`_completion_loader`](https://github.com/scop/bash-completion/blob/df8bc32be0989cef6c4baaa30230848f9d1ea4ad/bash_completion#L2059) as the default completion handler.

The `_completion_loader` will run [`__load_completion`](https://github.com/scop/bash-completion/blob/df8bc32be0989cef6c4baaa30230848f9d1ea4ad/bash_completion#L2028) with the current command as the first argument. That will look for files in [`$BASH_COMPLETION_USER_DIR`](https://github.com/scop/bash-completion/blob/df8bc32be0989cef6c4baaa30230848f9d1ea4ad/bash_completion#L2030), in [`$XDG_DATA_DIRS`](https://github.com/scop/bash-completion/blob/df8bc32be0989cef6c4baaa30230848f9d1ea4ad/bash_completion#L2033) and the package's own [`completions/`](https://github.com/scop/bash-completion/blob/df8bc32be0989cef6c4baaa30230848f9d1ea4ad/bash_completion#L2041) directory (so things like `wget` will work no matter what `XDG_DATA_DIRS` is).

If it can find a file matching the command name (possibly with a `.bash` suffix, or `_` prefix) it will source that file, which should set up proper completion for the command in question.

Changing `XDG_DATA_DIRS` after using completion on eg. `nix-env` won't have any effect on `nix-env` completion as the necessary functions are already loaded, and `complete -F _nix nix-env` have told bash that `nix-env` should use `_nix` as its completion function. You'll need to start a new shell to see any effect here.

`/etc/bash_completion.d` isn't lazy loaded and meant to be taken care of [here](https://github.com/scop/bash-completion/blob/df8bc32be0989cef6c4baaa30230848f9d1ea4ad/bash_completion#L2087), so you might want to set `export BASH_COMPLETION_COMPAT_DIR=$HOME/.nix-profile/etc/bash_completion.d`.

Hope that clarifies things.

From: "sorbits" <sorbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Install_git=E2=80=99s_bash_completion_so_that_i?= =?utf-8?q?t_is_loaded_on_demand?=
Date: Wed, 18 Sep 2019 06:16:31 +0000
Message-ID: <68366.rc325497774@nixpkgs.nixlore.dev>
In-Reply-To: <68366.rc325400193@nixpkgs.nixlore.dev>
References: <68366@nixpkgs.nixlore.dev> <68366.rc325400193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68366#discussion_r325497774
X-GitHub-Login: sorbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -141,8 +141,9 @@ stdenv.mkDerivation {
>        cp -a contrib $out/share/git/
>        mkdir -p $out/share/emacs/site-lisp
>        ln -s "$out/share/git/contrib/emacs/"*.el $out/share/emacs/site-lisp/
> +      mkdir -p $out/share/bash-completion/completions
> +      ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/git
>        mkdir -p $out/etc/bash_completion.d
> -      ln -s $out/share/git/contrib/completion/git-completion.bash $out/etc/bash_completion.d/
>        ln -s $out/share/git/contrib/completion/git-prompt.sh $out/etc/bash_completion.d/

The `git-prompt.sh` file contains support functions for setting up a custom prompt. It has nothing to do with bash completion (despite its location).

The old bash completion system eagerly loaded all files in `etc/bash_completion.d`.

I imagine someone took advantage of this eager loading and installed `git-prompt.sh` into `etc/bash_completion.d` to have the functions automatically available without requiring the user to manually having to source the file.

With the new location (`share/bash_completion/completions`) files are loaded on demand, that is, one would have to type `«command»` and press tab, before `«command».sh` gets loaded from `share/bash_completion/completions`.

Therefore it doesn’t make sense to move `git-prompt.sh` to the new location.

It should probably never have been installed in the old location, and with bash completion v1.90 or later, it is not automatically sourced anymore, so if anything should be done, it would probably be to not touch the file at all, but have users source it from `share/git/contrib`.

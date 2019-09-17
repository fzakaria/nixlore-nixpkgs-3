From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Install_git=E2=80=99s_bash_completion_so_that_i?= =?utf-8?q?t_is_loaded_on_demand?=
Date: Tue, 17 Sep 2019 21:46:33 +0000
Message-ID: <68366.rc325400193@nixpkgs.nixlore.dev>
In-Reply-To: <68366.patch.dc45fc4ca23e@nixpkgs.nixlore.dev>
References: <68366@nixpkgs.nixlore.dev> <68366.patch.dc45fc4ca23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68366#discussion_r325400193
X-GitHub-Login: matthewbauer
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

Shouldn't git-prompt.sh also be linked?

From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: install completions
Date: Tue, 04 Feb 2020 03:51:11 +0000
Message-ID: <79062.rc374462280@nixpkgs.nixlore.dev>
In-Reply-To: <79062.rc373870025@nixpkgs.nixlore.dev>
References: <79062@nixpkgs.nixlore.dev> <79062.rc373870025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79062#discussion_r374462280
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -19,6 +19,9 @@ buildGoPackage rec {
>  
>    postInstall = ''
>      install -D -m644 $src/rclone.1 $man/share/man/man1/rclone.1
> +    mkdir -p $bin/share/zsh/site-functions $bin/share/bash-completion/completions/
> +    $bin/bin/rclone genautocomplete zsh $bin/share/zsh/site-functions/_rclone
> +    $bin/bin/rclone genautocomplete bash $bin/share/bash-completion/completions/rclone.bash

unfortunately it does not work with `buildGoPackage`

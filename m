From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptly: add bash completion
Date: Sun, 11 Dec 2016 17:20:14 +0000
Message-ID: <21046.rc91860340@nixpkgs.nixlore.dev>
In-Reply-To: <21046.patch.b871a208e57c@nixpkgs.nixlore.dev>
References: <21046@nixpkgs.nixlore.dev> <21046.patch.b871a208e57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21046#discussion_r91860340
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aptly/default.nix b/pkgs/tools/misc/aptly/default.nix
> @@ -33,8 +33,8 @@ buildGoPackage {
>  
>    postInstall = ''
>      rm $bin/bin/man
> -    mkdir -p $out/etc/bash_completion.d
> -    ln -s ${aptlyCompletionSrc}/aptly $out/etc/bash_completion.d
> +    mkdir -p $out/share/bash-completion/completions
> +    ln -s ${aptlyCompletionSrc}/aptly $out/share/bash-completion/completions

Based on discussion here: https://github.com/NixOS/nixpkgs/issues/21053 completions should go to `bin` output, so please change to ` $bin/share/bash-completion/completions/`. I'm sorry for confusion.

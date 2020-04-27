From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: use subPackages, installShellFiles
Date: Mon, 27 Apr 2020 06:47:00 +0000
Message-ID: <86045.rc415552831@nixpkgs.nixlore.dev>
In-Reply-To: <86045.patch.3e4f1e5b675a@nixpkgs.nixlore.dev>
References: <86045@nixpkgs.nixlore.dev> <86045.patch.3e4f1e5b675a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86045#discussion_r415552831
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
> @@ -13,23 +13,19 @@ buildGoPackage rec {
> [...]
> -      --bash-completion $bin/etc/bash_completion.d/restic.sh \
> -      --zsh-completion $bin/share/zsh/vendor-completions/_restic \
> -      --man $bin/share/man/man1
> +      --bash-completion restic.bash \
> +      --zsh-completion restic.zsh \
> +      --man .
> +    installShellCompletion restic.{bash,zsh}
> +    installManPage *.?

I would make it a bit more conservative:

```suggestion
    installManPage *.1
```

It seems unlikely for restic to have pages other than `.1` however there might be other files that have end with `.` and a character.

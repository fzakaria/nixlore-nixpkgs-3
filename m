From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Fri, 14 Feb 2020 07:54:25 +0000
Message-ID: <79941.rc379290965@nixpkgs.nixlore.dev>
In-Reply-To: <79941.patch.be2ceb2efc0a@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev> <79941.patch.be2ceb2efc0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#discussion_r379290965
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -142,8 +138,6 @@ let
>              "$out/share/fish/functions/prompt_pwd.fish"
>        sed -i "s|nroff |${groff}/bin/nroff |"               \
>              "$out/share/fish/functions/__fish_print_help.fish"
> -      sed -i "s|/sbin /usr/sbin||" \
> -            "$out/share/fish/functions/__fish_complete_subcommand_root.fish"

It looks like `__fish_complete_subcommand_root.fish` got effectively inlined into `share/completions/doas.fish` and `share/completions/sudo.fish`, so instead of deleting this, we should retain it but run it on those two files instead.

Though looking further, those files also gained an inclusion of `/usr/local/sbin` as well, which we should handle Or more specifically, both files have the following line:

```fish
set -lx -a PATH /usr/local/sbin /sbin /usr/sbin
```

I admit I'm not clear as to why these completions are modifying the PATH, or why we're then un-modifying it.

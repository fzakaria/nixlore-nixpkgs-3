From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Fri, 14 Feb 2020 22:10:08 +0000
Message-ID: <79941.rc379667599@nixpkgs.nixlore.dev>
In-Reply-To: <79941.patch.be2ceb2efc0a@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev> <79941.patch.be2ceb2efc0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#discussion_r379667599
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -128,22 +127,22 @@ let
> [...]
>        sed -e "s|sed |${gnused}/bin/sed |"                  \
>            -i "$out/share/fish/functions/alias.fish"        \
> -            "$out/share/fish/functions/prompt_pwd.fish"
> +             "$out/share/fish/functions/prompt_pwd.fish"
>        sed -i "s|nroff |${groff}/bin/nroff |"               \
> -            "$out/share/fish/functions/__fish_print_help.fish"
> +             "$out/share/fish/functions/__fish_print_help.fish"
>        sed -i "s|/sbin /usr/sbin||" \

As previously mentioned the line was modified in 3.1.0 to be

```fish
set -lx -a PATH /usr/local/sbin /sbin /usr/sbin
```

So this is going to leave it as

```fish
set -lx -a PATH /usr/local/sbin
```

To that end, this should be modified as

```suggestion
      sed -i "s|/usr/local/sbin /sbin /usr/sbin||" \
```

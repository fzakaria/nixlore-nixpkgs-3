From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Fri, 14 Feb 2020 22:13:15 +0000
Message-ID: <79941.rc379668525@nixpkgs.nixlore.dev>
In-Reply-To: <79941.rc379667599@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev> <79941.rc379667599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#discussion_r379668525
X-GitHub-Login: cole-h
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

Would it be a better idea to just `sed -i "|/usr/local/sbin /sbin /usr/sbin|d"` (delete the matching line) then? No reason to keep it around if it doesn't do anything...

(and thanks for pointing that out, I totally forgot)

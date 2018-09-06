From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 11:25:59 +0000
Message-ID: <45728.rc215590063@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215582262@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215582262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215590063
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -117,13 +118,34 @@ in if configure == null then weechat else
> [...]
> +      #!${stdenv.shell}
> +      index=0
> +      next=
> +      declare -a list=("$@")
> +      for i in "$@"; do
> +        ((index+=1))
> +        if [[ "$i" = "--run-command" || "$i" = "-r" ]]; then
> +          next="$next;''${list[$index]}"

You currently append to `next` each time you find a `--run-command`, which is different from the default weechat behaviour.

However somebody upstream already said they'll "implement that quickly", so it should be fine as-is.

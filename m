From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 21:50:44 +0000
Message-ID: <45728.rc215789870@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215763666@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215763666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215789870
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -78,52 +79,83 @@ let
> [...]
> +    mkWeechat = bin: (writeScriptBin bin ''
> +      #!${stdenv.shell}
> +      index=0
> +      next=
> +      declare -a list=("$@")
> +
> +      # check if $@ contains a `--run-command` option. If so,
> +      # it will be merged with the `init' property from `weechat.override'.

I was definitely positively surprised, nice when upstream is so reactive :)

Yeah no reason to rebase it I think. You could make use of fetchpatch's `includes` if the translation files are the only issues (that really are a *lot* of translation files). Otherwise the comment to the version is also fine.

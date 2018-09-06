From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 21:46:30 +0000
Message-ID: <45728.rc215788856@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215763666@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215763666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215788856
X-GitHub-Login: Ma27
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

now this was fast :D 
Unfortunately the patch doesn't apply onto v2.2, I'll try to rebase it, but it seems to be a bit of work 
as several translation files are affected.

From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 22:16:51 +0000
Message-ID: <45728.rc215795467@nixpkgs.nixlore.dev>
In-Reply-To: <45728.rc215763666@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.rc215763666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215795467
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

No need to spend too much time on this then. We just need to make sure that the code doesn't stay around forever and for that the comment should be enough.

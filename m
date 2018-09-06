From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Thu, 06 Sep 2018 14:05:52 +0000
Message-ID: <45728.rc215638423@nixpkgs.nixlore.dev>
In-Reply-To: <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215638423
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -78,52 +79,77 @@ let
> [...]
> +    in init + scripts;
> +
> +    mkWeechat = bin: (writeScriptBin bin ''
> +      #!${stdenv.shell}
> +      index=0
> +      next=
> +      declare -a list=("$@")
> +      for i in "$@"; do

A short comment that explains what this does would be nice.

From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 05 Sep 2018 21:57:38 +0000
Message-ID: <45728.rc215438568@nixpkgs.nixlore.dev>
In-Reply-To: <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev> <45728.patch.a8efe614123e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#discussion_r215438568
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
> @@ -117,13 +118,25 @@ in if configure == null then weechat else
> [...]
> -  '') // {
> -    name = weechat.name;
> -    unwrapped = weechat;
> -    meta = weechat.meta;
> +
> +    init = let
> +      init = config.init or "";
> +      scripts = builtins.concatStringsSep "\n" (map (s: "/script load ${s}") (config.scripts or []));

Why first concat with newlines just to replace them by `;`?

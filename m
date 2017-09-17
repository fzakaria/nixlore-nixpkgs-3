From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sun, 17 Sep 2017 02:30:27 +0000
Message-ID: <29290.c330008079@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-330008079
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, well if you don't need to run `xmodmap`, then you don't need any `sessionCommands` at all and you can just remove it. :) It's just for running extra commands if you need it, just like an `.xinitrc` file would, see https://nixos.org/nixos/options.html#displaymanager.sessioncommands.

And that is the correct syntax, the `with pkgs;` just brings `pkgs` into scope for the `lib.mkAfter ''xmodmap /path/to/.Xmodmap'';` part. Although I'm not sure why it's brought into scope, nor what `mkAfter` even does. :woman_shrugging: With a quick search, it seems like you may have gotten this from https://wiki.haskell.org/Xmonad/Installing_xmonad#NixOS. 

There's https://nixos.wiki/ now, but I'm not sure if it's anything like the old wiki.

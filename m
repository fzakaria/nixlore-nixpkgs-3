From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: 1.4 (NEW) (WIP)
Date: Thu, 06 Jul 2017 17:31:17 +0000
Message-ID: <11626.c313465057@nixpkgs.nixlore.dev>
In-Reply-To: <11626@nixpkgs.nixlore.dev>
References: <11626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11626#issuecomment-313465057
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing about i3blocks is that you can specify a path with `command=${PATH_TO_SCRIPTS}/$BLOCK_NAME` where `${PATH_TO_SCRIPTS}` is wherever the scripts are and `$BLOCK_NAME` gets filled in by i3blocks. After doing this, you can just specify the block itself and not worry about providing the command if it's one of the default ones.

Now as for the location. I don't remember setting it, but my config starts with `command=/nix/store/d96v4327c2jr41prylp6hq42n6dlwch7-i3blocks-1.4/libexec/i3blocks/$BLOCK_NAME`. If you can't find this path, then you should still be able to use `/run/current-system/sw/libexec/i3blocks/$BLOCK_NAME` if installed globally or `$HOME/.nix-profile/libexec/i3blocks/$BLOCK_NAME` if installed to the user.

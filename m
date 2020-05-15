From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Fri, 15 May 2020 19:29:51 +0000
Message-ID: <87895.c629439073@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-629439073
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with a firefox session started like this:
> `nix-shell '<nixpkgs>' -p firefox --pure --command 'env MOZ_ENABLE_WAYLAND=1 firefox'`

by the fact i'm getting https://github.com/swaywm/wlroots/issues/1595 i'm fairly sure this resulted in an X11 firefox session

edit as to not pile on notifications:
`nix-shell '<nixpkgs>' -p firefox-wayland --pure --command 'firefox'`
yields
`(firefox:3489): Gtk-WARNING **: 21:31:59.004: cannot open display: :1`

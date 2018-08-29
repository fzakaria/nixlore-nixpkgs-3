From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/weechat: add module
Date: Wed, 29 Aug 2018 16:01:07 +0000
Message-ID: <45728.c417007021@nixpkgs.nixlore.dev>
In-Reply-To: <45728@nixpkgs.nixlore.dev>
References: <45728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45728#issuecomment-417007021
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any reason you went with a nixos module? I feel like adding the configuration through a package wrapper may be nicer.

I originally wanted to make the weechat module of @yegortimoshenko ready to merge and wanted to see if it's possible to easily add support for scripts (which is easily doable by adding `/script load $path` to `services.weechat.init`). Previously I assumed that scripts are only loadable if they're installed in `~/.weechat`, however absolute paths are possible as well.

I'm not sure if we want to duplicate the `weechat_fifo` the logic of the previously written module in the package (and if it's even possible), but I'm happy to discuss about it to see which is the best decision for nixpkgs :)

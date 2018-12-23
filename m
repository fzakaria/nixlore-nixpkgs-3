From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix zprofile configure flag
Date: Sun, 23 Dec 2018 17:14:44 +0000
Message-ID: <52718.c449651171@nixpkgs.nixlore.dev>
In-Reply-To: <52718@nixpkgs.nixlore.dev>
References: <52718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52718#issuecomment-449651171
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as we're making `--enable-zprofile` actually overridable (without the messy `preConfigure = null`), that kind of obviates the need for a shim, doesn't it? Everything it's doing is the default behavior of zsh except for conditionally sourcing /etc/profile _on NixOS only_. And it seems like the real problem *there* is that NixOS users can have `shell = pkgs.zsh` without also having `config.programs.zsh = enable`... maybe that's what really needs to be fixed.

My thought is that NixOS-specific stuff should be moved into `nixos/` somehow. I don't know whether that's the prevailing opinion but the `XXX: think/discuss about this...` is from 2011 so it could be time to revisit that conversation.

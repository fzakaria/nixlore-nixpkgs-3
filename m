From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix zprofile configure flag
Date: Sun, 23 Dec 2018 18:25:07 +0000
Message-ID: <52718.c449655155@nixpkgs.nixlore.dev>
In-Reply-To: <52718@nixpkgs.nixlore.dev>
References: <52718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52718#issuecomment-449655155
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as we're making --enable-zprofile actually overridable (without the messy preConfigure = null), that kind of obviates the need for a shim, doesn't it?

I don't really see how configureFlags being easily overridable has that much to do with the shim. As you note the purpose is making sure zsh have a workable environment in the absence of `/etc/zprofile` on nixos. While this probably isn't extensively used, it is possible to hit it without misconfiguring the users `shell`. In general running zsh from a bare bones environment (eg. cron could be such a case I believe).

The shim have been there a long time, which means there's most likely users relying on the behavior. So while I wouldn't be eager to add the functionality today, removing it now, without a replacement, isn't great either. 

In the end making configureFlags easily overridable should be uncontroversial and address your main concerns. Removing the shim carries the risk of breaking existing users while the upside is mostly having a shorter/cleaner zsh derivation (the maintenance burden looks trivial to me, not requiring any changes since its introduction in 2011).

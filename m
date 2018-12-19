From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] [WIP] deepin: updates, new packages and fixes
Date: Wed, 19 Dec 2018 21:19:13 +0000
Message-ID: <52403.c448747436@nixpkgs.nixlore.dev>
In-Reply-To: <52403@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403#issuecomment-448747436
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > At one point (I hope soon) a NixOS service to start the DDE from the login manager will also be added.
> 
> > Should be easier to implement now that we have 'upstream' session support.
> 
> Is there any documentation on how to make use of 'upstream' session on NixOS?

You should set [this option](https://github.com/NixOS/nixpkgs/blob/65dfc2b272819760f7c7adf848ccff36390c0425/nixos/modules/services/x11/display-managers/default.nix#L261) to `[ deepin.startdde ]` in the deepin desktop-manager module.

Though I would start with getting a greeter module which should be simple because they're using [lightdm](https://github.com/linuxdeepin/dde-session-ui/tree/master/lightdm-deepin-greeter).
(those go [here](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/x11/display-managers/lightdm-greeters))

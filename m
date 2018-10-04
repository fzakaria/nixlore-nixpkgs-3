From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/startx: init
Date: Thu, 04 Oct 2018 15:58:39 +0000
Message-ID: <47773.c427073634@nixpkgs.nixlore.dev>
In-Reply-To: <47773@nixpkgs.nixlore.dev>
References: <47773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47773#issuecomment-427073634
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will reusing `.xsession` script just work, can I just put `exec .xsession` in `.xinitrc`?

Yes. On my system I use `home-manager` to generate `.xsession` and do that.

> Why `displayManager.lightdm.enable = lib.mkForce false;`?

`lightdm` is enabled by default [here](https://github.com/NixOS/nixpkgs/blob/de93b32f902fef6243af2edcf9b2d1c28763f9d0/nixos/modules/services/x11/xserver.nix#L551). I don't like the logic above that line as it's non-modular and don't want to add another display manager to it. That's why I chose `mkForce`. The default mechanism needs refactoring, but let's leave that for  another PR.

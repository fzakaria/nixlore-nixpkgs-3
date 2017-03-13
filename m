From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad recompile fails
Date: Mon, 13 Mar 2017 22:16:15 +0000
Message-ID: <23849.c286260977@nixpkgs.nixlore.dev>
In-Reply-To: <23849@nixpkgs.nixlore.dev>
References: <23849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23849#issuecomment-286260977
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xmonad-with-packages is only a wrapper which you pass packages to that you want included with your ghc environment xmonad is running in (see the xmonad [module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/window-managers/xmonad.nix)) for how it should be used). If you are on nixos you should install xmonad with the module:
``services.xserver.windowManager.xmonad.enable
services.xserver.windowManager.xmonad.enableContribAndExtras``
Otherwise just override the xmonad-with-packages just as in the nixos module.

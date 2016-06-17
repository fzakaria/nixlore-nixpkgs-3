From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad no man page
Date: Fri, 17 Jun 2016 09:54:06 +0000
Message-ID: <16282.c226729276@nixpkgs.nixlore.dev>
In-Reply-To: <16282@nixpkgs.nixlore.dev>
References: <16282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16282#issuecomment-226729276
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to install xmonad in either your system environment (using `systemPackages` in configuration.nix) or your user environment (using `nix-env`) to get the man pages. Just having the path in the store is not enough, it also needs to be in your environment. 

Not sure if this is a bug, you probably got into this situation by using `services.xserver.windowManager.enable = true` to enable xmonad, right? Perhaps we should add the man pages for xmonad to the system configuration in that module.

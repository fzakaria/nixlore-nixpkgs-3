From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manual runs as root
Date: Sun, 22 Mar 2020 22:16:51 +0000
Message-ID: <83157.c602285145@nixpkgs.nixlore.dev>
In-Reply-To: <83157@nixpkgs.nixlore.dev>
References: <83157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83157#issuecomment-602285145
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume using an unprivileged user was neglected as the service should normally only be active on the installation CD which provides a root shell anyway (i.e. this isn't a problem in this case).

However, I completely agree that this is unexpected and not desirable (with severe security implications when used outside of the installation CD). IMO at the very least the security implications should be clearly documented in the description of the module (ideally even when using an unprivileged user) and I would also prefer to use an unprivileged user (could e.g. use a dynamic user for the [service](https://github.com/NixOS/nixpkgs/blob/992245f84461a4712dbb8d999bdc689cfa90c7c7/nixos/modules/services/misc/nixos-manual.nix#L60)) or hide the module from the manual (internal option), only use it for the live CD, etc.

cc @edolstra @oxij @vcunat any thoughts/suggestions?

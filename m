From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pull module blacklist from Ubuntu and use it by default
Date: Tue, 28 Jan 2014 12:05:09 +0000
Message-ID: <1618.c33472536@nixpkgs.nixlore.dev>
In-Reply-To: <1618@nixpkgs.nixlore.dev>
References: <1618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1618#issuecomment-33472536
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on using their blacklist. However, I would just inline pkgs/os-specific/linux/kmod-blacklist-ubuntu/default.nix in nixos/modules/system/boot/modprobe.nix, since we don't really need it as a separately installable package.

Also, this makes the core system depend on Bazaar, which is maybe not so nice. Actually, can't we just copy the blacklist verbatim?

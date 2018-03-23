From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: make systemd-nspawn work out of the box on a NixOS root filesystem
Date: Fri, 23 Mar 2018 11:07:43 +0000
Message-ID: <35364.c375625271@nixpkgs.nixlore.dev>
In-Reply-To: <35364@nixpkgs.nixlore.dev>
References: <35364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35364#issuecomment-375625271
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhendric reported problems with the `Boot=no` workaround for the docker profile creating `/init` and not `/sbin/init` (which I can't reproduce and therefore did not notice). Options:

a) make docker use `/sbin/init` as well, which would require changes in the docker files

b) make `systemd-nspawn` search at `/init` as well, if we want to avoid `/sbin/init`

c) split the config for docker and lxc, and fix [this TODO](https://github.com/florianjacob/nixpkgs/blob/6a6847f15486eeba8e2b54d2710f0f61836b8cfe/nixos/modules/virtualisation/lxc-container.nix#L7) while we are at it. I don't know what @edolstra had in mind there, though - move `profiles/docker-container.nix` to `virtualization`? Don't treat it as a separate file at all, but include it in the importing files `virtualization/docker-image.nix` and `virtualization/lxc-container.nix`?

Just discovered this, might be relevant as well: https://github.com/florianjacob/nixpkgs/blob/6a6847f15486eeba8e2b54d2710f0f61836b8cfe/nixos/modules/system/boot/loader/init-script/init-script.nix

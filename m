From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: make systemd-nspawn work out of the box on a NixOS root filesystem
Date: Tue, 27 Feb 2018 13:08:45 +0000
Message-ID: <35364.c368867640@nixpkgs.nixlore.dev>
In-Reply-To: <35364@nixpkgs.nixlore.dev>
References: <35364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35364#issuecomment-368867640
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As docker is not really about starting OSes but more like start anything and just give me the right executable, in contrast to lxc, I now think putting this in lxc is the right way.

I added a commit which *should* copy `/etc/os-release` to the containerTarball, but I can't test it, because on my system, `nix-build nixpkgs/nixos/release-combined.nix -A nixos.containerTarball.x86_64-linux` against my branch in `nixpkgs/` does not do anything, strangely. :thinking: If anybody knows what's going on there or can test this themselves, please let me know!

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.ova build fails on Hydra
Date: Fri, 16 Jun 2017 19:24:37 +0000
Message-ID: <25901.c309113538@nixpkgs.nixlore.dev>
In-Reply-To: <25901@nixpkgs.nixlore.dev>
References: <25901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25901#issuecomment-309113538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, `/nix/store` seems to use `1775 root nixbld` on standard NixOS, but that's only the sticky bit, not set(u/g)id.  If I read [the seccomp code](https://github.com/NixOS/nix/blob/1.11-maintenance/src/libstore/build.cc#L2262) right, it only attempts to disallow those two bits.

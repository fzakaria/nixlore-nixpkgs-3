From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install ignores command line flags depending on order
Date: Sun, 03 Sep 2017 07:47:12 +0000
Message-ID: <28913.c326789719@nixpkgs.nixlore.dev>
In-Reply-To: <28913@nixpkgs.nixlore.dev>
References: <28913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28913#issuecomment-326789719
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea seems to be to allow passing a command, e.g. `nixos-install --root /mnt/nixos --chroot zsh` if you despise the idea of using bash — the `--chroot` will consume the rest of the arguments. So in this case it's trying to chroot into `/mnt` and run `--root /mnt/nixos`.

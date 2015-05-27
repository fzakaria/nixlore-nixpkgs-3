From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheStdenv does not pass libc tests
Date: Wed, 27 May 2015 16:23:07 +0000
Message-ID: <2387.c105984041@nixpkgs.nixlore.dev>
In-Reply-To: <2387@nixpkgs.nixlore.dev>
References: <2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2387#issuecomment-105984041
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I did, but with 0777. /etc/nix/nix.conf (I copied it off of read-only) has `build-use-chroot = false` and `/var/cache/ccache` in `build-chroot-dirs`. So does /etc/nixos/configuration.nix, and I'm using `--option build-extra-chroot-dirs /var/cache/ccache=/var/cache/ccache/ --option build-use-chroot false` (I switched to `/var/cache/ccache`).

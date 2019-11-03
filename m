From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Sun, 03 Nov 2019 19:22:05 +0000
Message-ID: <66528.c549169573@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-549169573
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing we need to keep in mind is that there are multiple platforms (using glibc).  I did some investigation in [a temporary branch](https://github.com/vcunat/nixpkgs/commits/p/update-stdenv-bootstrap-tools):
- x86_64: tested /nix/store/21zzaia2nca8p5vpcrklrdqlj843q2wf-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz

  EDIT: to be clear, to use this you need to first `nix build $file` and then `nix-prefetch-url file://$file` &ndash; that way you get the correctly hashed file from binary cache, at least unless their upload to tarballs.nixos.org happens in future.
- x86_64-musl: seems to be 7.3 which should be OK; also I don't expect it uses glibc anyway
- i686: tested /nix/store/l1r0lyzdr2n5qqz68rwxnh71qjd5s4ay-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz
- aarch64: /nix/store/fwrp466vixrzc63l4kvlslalfsxkjnvk-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz
	and optionally with /nix/store/fwrp466vixrzc63l4kvlslalfsxkjnvk-stdenv-bootstrap-tools/on-server/busybox
	* FIXME: when combined with the glibc-2.30 branch, bzip2 won't build during bootstrapping (<- python3 <- glibc)
		/nix/store/w9yzgh5sr7i65icbb3gcdjyc7y1zksfc-bzip2-1.0.6.0.1.drv
- aarch64-musl, armv6l-musl: seems to be 6.4 which should be OK; also I don't expect it uses glibc anyway

- loongson2f: probably didn't work anymore, not changed hash since 2010 (40405d03ac)
- armv7l, armv6l, armv5tel: I see gcc-5.4; @dezgeg: do you have some reasonable way of testing these?  I have a v7 router, but it perhaps won't be easy for me to set up nix in there, even though LXC is supported.

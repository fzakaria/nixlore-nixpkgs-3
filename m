From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 09 Sep 2015 19:21:01 +0000
Message-ID: <287.c139020006@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-139020006
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude Could you find time to try this with stdenvDarwinPure? (Or is this just based on too old branch to work with darwin yet?)

I tried the example in [texlive-new](https://github.com/vcunat/nixpkgs/blob/p/tex-space-stdenv/pkgs/tools/typesetting/tex/texlive-new/default.nix) with stdenvDarwinPure + chroot and got:

```
make[1]: Leaving directory '/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-texlive-bin-2015.drv-0/texlive-20150521-source/Work/texk/texlive/tl_scripts'
/nix/store/wi3g7v6xq9i2wmlqhkpn1wrz8bi1imks-stdenv-darwin/setup: line 79: wrapProgram: command not found
builder for ‘/nix/store/kvidlpncfjicprhxwpbf1mg998iw3j7f-texlive-bin-2015.drv’ failed with exit code 127
cannot build derivation ‘/nix/store/fxvh86x0yxbxq0bmp43m3m974f84mzqd-texlive-combined-2015.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zw596kgrijgavr7xjmhb32ql3lqhp2lp-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zw596kgrijgavr7xjmhb32ql3lqhp2lp-env.drv’ failed
```

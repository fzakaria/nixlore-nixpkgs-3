From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Thu, 10 Sep 2015 12:24:35 +0000
Message-ID: <287.c139218769@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-139218769
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks! Next darwin-specific (?) issue:
```
make[1]: Leaving directory '/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-texlive-core-big.bin-2015.drv-0/texlive-20150521-source/Work/libs/luajit/include'
mv: missing destination file operand after '/nix/store/642wmnrq2w07y1adcgqpvv1mi4d7fiyk-texlive-core-big.bin-2015-luatex/lib/'
Try 'mv --help' for more information.
builder for ‘/nix/store/7nq4vznyj5y99v7kh7i4x8nzy9s0ssi7-texlive-core-big.bin-2015.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/87p0ys22bvb4z6amgj7pqip36vgib5f8-texlive-combined-2015.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2rkiva34aw5y3kjjz7yfvnl3f5pwjw44-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2rkiva34aw5y3kjjz7yfvnl3f5pwjw44-env.drv’ failed
```
And this was the example being built:
```
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "env";
  buildInputs = [
   (texlive.combine {
      inherit (texlive) scheme-small collection-langkorean algorithms cm-super;
   })
  ];
}
```

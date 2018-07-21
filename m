From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sat, 21 Jul 2018 05:00:42 +0000
Message-ID: <41340.c406770961@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-406770961
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if anything will be interested in this (other than @i-am-the-slime), but I was able to use GHC-8.0.2 to work around this.

Here is a way to run the code.  It is using commit [a4fcfdb24](https://github.com/cdepillabout/termonad/tree/a4fcfdb246e2b92058a15b5d3ef2d90213979ef8):

```sh
$ git clone git@github.com:cdepillabout/termonad.git
$ cd termonad
$ git checkout 8d371be175c3bb40c2204fefe538462ff9a5186b
$ stack --nix build
```

This is using GHC-8.0.2 from the nixpkgs for NixOS-18.03.

In case anyone is interested, GHC-8.2.2 also didn't work for any version of nixpkgs I tested.  I tried a bunch of different ones all the way back to 17.09.

From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin can't unpack nghttp2-0.7.13.tar.xz because there's no xz in stdenv
Date: Wed, 13 May 2015 16:47:01 +0000
Message-ID: <7825.c101742109@nixpkgs.nixlore.dev>
In-Reply-To: <7825@nixpkgs.nixlore.dev>
References: <7825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7825#issuecomment-101742109
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. looking at this further. It looks like nghttp2 is trying to be downloaded _before_ xz. Thats not going to work. Here is what part of my dependency list looks like.

```
unpacking source archive /nix/store/262dmrsf8cnv9h915rasjsp77rwxgf49-nghttp2-0.7.13.tar.xz
/nix/store/18cbyb968m1313sgxfhgyf2cc85fynmi-stdenv-darwin-boot-1/setup: line 500: xz: command not found
do not know how to unpack source archive /nix/store/262dmrsf8cnv9h915rasjsp77rwxgf49-nghttp2-0.7.13.tar.xz
builder for ‘/nix/store/23ss53g8jb0j64yv30d8711gnm05fqpk-libnghttp2-0.7.13.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/8lwp3v6lk673305gqbhrqajcia0daab8-curl-7.42.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1c0axs0amcwy672ap1wb4fd5m9l5w1lj-xz-5.2.1.tar.bz2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zp9fq4m5sqflladgvvn4ky5arf7facxb-xz-5.2.1.drv’: 1 dependencies couldn't be built
```

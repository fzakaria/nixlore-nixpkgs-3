From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: 4.2.0 -> 4.2.1
Date: Wed, 28 Feb 2018 23:25:25 +0000
Message-ID: <36126.c369419462@nixpkgs.nixlore.dev>
In-Reply-To: <36126@nixpkgs.nixlore.dev>
References: <36126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36126#issuecomment-369419462
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill see https://github.com/ethersex/ethersex/issues/506

I did not try to find the actual bug, it seemed like a very (too) deep rabbit hole, so I stopped and inversed. :rabbit: :smile_cat: :tophat: :running_woman: 

In short, to reproduce you have to do

```
git clone https://github.com/ethersex/ethersex
cd ethersex
nix-shell -p pkgconfig gcc git m4 gdb avrgcc avrlibc avrbinutils avrdude ncurses perl
make menuconfig
```

the result should be an ncurses interface similar to that one:

![e6](http://www.ethersex.de/images/2/23/E6menuconfig.png)

From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bzip2: 1.0.7
Date: Thu, 18 Jul 2019 12:53:29 +0000
Message-ID: <64817.c512802220@nixpkgs.nixlore.dev>
In-Reply-To: <64817@nixpkgs.nixlore.dev>
References: <64817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64817#issuecomment-512802220
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @vcunat @copumpkin 

What's up with the "libtoolized" SUSE patch? AFAICT all it does it produce a useless `.la` file. Both the `.so` and the `.a` build without it; I rebuilt it with the stock 1.0.8 tarball and and shared-object Makefile and it seems to be fine.

Hardly any packages even depend on `bzip2.out` anyway; `sublime3` mentions it in a weird `postFixup`, but that `postFixup` seems to break things rather than fix them, so I can't really test anything.

The other one is `bitwig-studio1` which explicitly references `${bzip2.out}/lib/libbz2.so.1.0.6` for some insane reason (edit: I guess the `ln` is the wrong way round). It's dynamically loaded though, and I don't care enough to try and find what feature uses it.

Perl also mentions `bzip2.out`. Not sure what to make of that.

From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Thu, 27 Dec 2018 23:03:15 +0000
Message-ID: <41340.c450248321@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-450248321
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with the `clang` bug is that on Darwin `clang` eventually calls system `ld64`, which doesn’t support a response file. Unfortunately, `-filelist` is not the same as the response file, as you can’t give options in it, you can only give input files. This issue here is caused mostly by the growing number of libraries, which translates into the growing number of _options_; by making `clang` pass inputs to `ld` via `-filelist` we do not really solve the problem, although we slightly improve on it, of course. I guess, this is the reason for the lack of activity.

To be honest, I don’t think anyone expects Apple to implement this in `ld64`. One viable strategy would be to patch `ld64` ourselves, then patch `clang` ourselves, tell it to use our `ld` instead of the system one, and then maintain a patched linker and a patched C compiler 🙄. The good news is that the `clang` patch _might be_ upstreamable, if hidden behind some sort of `--with-gnu-ld`, similar to GCC, but maybe with a more indicative name. The bad news is that a patched linker is still meh 🤷‍♂️. (Although, maybe, just maybe, if we send this patch to Apple...)

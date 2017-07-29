From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Sat, 29 Jul 2017 12:29:23 +0000
Message-ID: <27657.c318828036@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318828036
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that wrapper is more visible with exec, at least when using ps: it makes it so that either `/nix/store/…-gcc-wrapper-…/bin/ld` (the wrapper) or `/nix/store/…-binutils-…/bin/ld` (the linker) is running at any given time (for the same input).

@orivej Hmm, somehow that doesn't seem to work for me, at lest in htop on Ubuntu 16.04, see this screenshot:

![screenshot from 2017-07-29 14-25-46](https://user-images.githubusercontent.com/399535/28744843-014d63cc-746a-11e7-8417-0c90d26cca2e.png)

It shows that the `bash -e /nix/store/nswx2gii9g8zacx1h42jskr3scszwj9z-gcc-wrapper-5.4.0/bin/ld.gold` has been running for `1.32` seconds, which is much longer than the 80 milleseconds that the wrapper takes for me now.

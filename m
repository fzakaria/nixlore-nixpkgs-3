From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fake uname implementation to the Linux stdenv (that returns hardcoded values)
Date: Wed, 26 Apr 2017 10:37:43 +0000
Message-ID: <25240.c297346139@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240#issuecomment-297346139
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was playing with a similar solution last week (https://github.com/expipiplus1/nixpkgs/blob/17c8652edbe164457e763d37cdaea03cd7251f91/pkgs/tools/misc/coreutils/uname-armv7l.patch) and discovered that (annoyingly) some packages use a system call to determine that machine instead of calling `uname`, the go 1.4 compiler is an example.

~~@grahamc~~ @bennofs mused if it would be possible to use some systemtap magic to intercept the system call

@bennofs has suggested overriding the `uname` function in libc by using `LD_PRELOAD`

Edit, I misremembered who mentioned systemtap

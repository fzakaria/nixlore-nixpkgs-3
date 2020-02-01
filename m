From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Sat, 01 Feb 2020 08:41:06 +0000
Message-ID: <71684.c581008599@nixpkgs.nixlore.dev>
In-Reply-To: <71684@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#issuecomment-581008599
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same goes for the line length, I'm _theoretically_ fine with the limit and I do enforce 79 chars myself when writing Nix code, but this falls short if you have things like this:
> ... even though the line length is fine on the Nix side. Worse off, if you have a line where the derivation name is just long enough so `black` would break it, a simple version change of a derivation could break the validation of the test script, eg. if you have `somedrv-1.0.99` versus `somedrv-1.1.0`.

There is generally a flag to turn it off for tests. 

https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/testing-python.nix#L99

I found black relatively "patronizing" during development, but in the end it gives all python code a "uniform" look and i find that pretty appealing while reading code.
But the problem you just described sounds indeed painful. If we ever run into it in a certain frequency, i could imagine relaxing specific black rules.

From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] stdenv: support __structuredAttrs, opt-in per package
Date: Sun, 12 Apr 2020 03:40:27 +0000
Message-ID: <85042.c612559075@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042#issuecomment-612559075
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tested each of these on a random sample of packages. To find subtle differences that don't simply cause the build to fail, I compared the build log against baseline.
> 
> For comparing build logs, a plain diff shows a lot of noise -- due to the different output path, and to nondeterminism in e.g. the order sources get compiled in. I wrote a little script to normalize these out. In many cases that made the diff between logs completely empty; in the rest, I read through the remaining diff by hand.

In case they're useful to anyone else, or if only to help make clear just how these tests were done, here's:
* the small [scaffold](https://gist.github.com/gnprice/ab0d9a6d97bec5c9a0f3813b8f57c8c9) I used for building each sampled package;
* the [`difflog` script](https://gist.github.com/gnprice/1864b871656773f78f419201e8b5cda3) I used for normalizing out boring changes in the build logs.

I'm pretty happy with the `difflog` tool -- it did quite a lot to make the diffs manageable to read. As mentioned in the details-expando in the OP, it made it possible for me to spot a couple of subtle (one- or two-line) changes when enabling structured attrs on certain packages. Both of those, I had completely missed when scanning through the same build logs before I went and wrote that tool.

The other essential ingredient in reading these logs was `git diff --no-index`, and in particular the "color-moved" feature of `git diff`. After normalization, some packages' log diffs remained several thousand lines long. With that feature [enabled](https://gist.github.com/gnprice/5f71b63464a76bd7e0480f207b1bbff3), almost every line was in a color showing it was merely reordered (in particular lots of compiler warnings), so I could scan through the whole thing and look closely at only the lines that had actually changed.

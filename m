From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Mon, 26 Mar 2018 18:05:37 +0000
Message-ID: <37840.c376258438@nixpkgs.nixlore.dev>
In-Reply-To: <37840@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#issuecomment-376258438
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we teach people to use unixtools instead of utillinux people already know? Would it be simpler to just call it utilinux?

I guess that's possible. It's a little bit inaccurate because of how many things are unavailable in BSDs:

https://en.wikipedia.org/wiki/Util-linux

> Maybe it is better to have a unixtools derivation that includes only the tools provided on all supported platforms?

That seems like a good idea, and something I think we can do with buildEnv.

> An alternative to have one set of packages would be to explicit: for example having an attribute called kill.

So I thought about this and I think for kill and ps at least it makes sense. We probably still want some sort of compatibility for procps, etc.

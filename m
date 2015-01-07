From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add radeontop: monitor utilization of AMD Radeon GPUs
Date: Wed, 07 Jan 2015 21:13:34 +0000
Message-ID: <5540.c69093044@nixpkgs.nixlore.dev>
In-Reply-To: <5540@nixpkgs.nixlore.dev>
References: <5540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5540#issuecomment-69093044
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rycee: Just a quick comment on your package. I think makeFlagsArray is not intended for use as a package attribute, rather it should be defined in shell code. From the manual: "Note that shell arrays cannot be passed through environment variables, so you cannot set makeFlagsArray in a derivation attribute (because those are passed through environment variables): you have to define them in shell code."

Good catch. It still worked because I wasn't actually storing an array.

A quick search of `nixpkgs` shows some other (suspicious?) usage of it as an attribute, sometimes even as a Nix ~~array~~ list. Hence my confusion. Thanks!

> @rycee: In general, though, I think it is best to use a tagged version and add necessary bug fixes as patch files. I couldn't find any "official" word on this topic, though. Is the fix of the bug you mention limited to a single git commit?

It is. The others are some straightforward fixes for other bugs too, though, as well as new hardware PCI IDs that shouldn't add any new ones. Since the last release is quite old (almost a year), and I haven't got a response about a new one, I decided to just use fetchgit. Seems to be quite common in the tree.

(But I'm not wedded to fetchgit. We just like each other a lot.)

From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many Lutris packages
Date: Wed, 08 Apr 2020 17:34:15 +0000
Message-ID: <84647.c611091902@nixpkgs.nixlore.dev>
In-Reply-To: <84647@nixpkgs.nixlore.dev>
References: <84647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84647#issuecomment-611091902
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just a random passersby looking for a different bug, but this caught my eye.

There are several different things going on here:

 - It's a common pattern on certain distributions which try to make a Free-software environment possible (even if optional) to offer duplicated packages with a `-free` suffix without proprietary dependencies or features. Which should explain the difference between `lutris` and `lutris-free`
 - In nixpkgs in particular, it's also a frequent pattern to "wrap" software which won't play nice on an environment which doesn't respect the FHS (such as a Nix environment). This results in a `lutris` package, which is what users are normally expected to use, and the `lutris-unwrapped` package that really contains the program data and is actually pulled in as a dependency for `lutris`.
 - You, intentionally or otherwise, seem to have two different channels available for your user, one under the `nixos` namespace and other under `nixpkgs`. This results on you seeing six packages, instead of the real three.

I'd say this issue is, in fact, two different documentation bugs.

 1. Surely if only one of the variants can get a description, the `-unwrapped` one is the least worthy of it? In any case, it wouldn't be a stretch to ask for shortdescs in each variant for this exact usecase :)
 2. The dual channel thing is looking like a misunderstood manual. Maybe the language could be revised.

I don't really have the time, nor probably the knowledge, to fix the descriptions for variants (as in, I don't even know if it's possible to have different descriptions for each).

I'd be interested on fixing 2 though, if it's at all what's going on here. @TheEvilSkeleton, are you aware of this duplication? Is it intentional? If it is, what was your reasoning to have two channels instead of using the `nixos` one directly? Remember I don't know how much you know, I'm looking to understand your reasoning to see if this kind of confusion can be avoided without resorting to RTFM in the future. Maybe you knew exactly what you were doing and my questions are bogus after all ¯\\_(ツ)_/¯

On a related note: could `nix search` be taught that `pname`, `pname-free` and `pname-wrapped` are the same thing, and somehow conflate the three? If not because they have the same source file, just assuming the naming convention stands.  I don't think that last part resembles a good idea, but, as I said, I believe a better job could be done in a supposedly user-friendly tool :/

If it helps, what I'm imagining looks kind of like this, with a slightly more interesting example:
```
$ nix search firefox
* nixpkgs.firefox (firefox, firefox-bin, firefox-unwrapped, firefox-bin-unwrapped, firefox-esr, firefox-esr-52, firefox-esr-60)
 Mozilla Firefox packages
  * Wrapped program: see linktomanual to learn more
  Variants: (or whatever we actually call these)
  - firefox: Latest public stable version, compiled from source. 74.0.1
  - firefox-bin: Latest public stable version, downloaded from official binaries.  74.0.1
  - firefox-esr: Rolling ESR version for your nixpkgs version. 60.9.0esr
  - firefox-esr-52: Pinned ESR. 52.9.0esr
  - firefox-esr-60: Pinned ESR at version 60.9.0esr
```

With relevant shiny/bold colours so the search term is highlighted, as currently. I'm just terrible at markdowning. Add aliases handling (not pictured out of not knowing how to present `esr` as an alias of `esr-60` without the "rolling" nature of that particular one) and I could actually feel motivated to find why my `nix-search` hasn't returned a single result for any query in probably forever.

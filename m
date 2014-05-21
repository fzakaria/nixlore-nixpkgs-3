From: "klao" <klao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Wed, 21 May 2014 13:57:45 +0000
Message-ID: <2447.c43757330@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-43757330
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing as this discussion isn't going anywhere, I'd like to summarize all the main arguments pro and cons this proposal. Then we can have a final round of discussion and close it.

### Main argument
- 1. `tzdata` is just another library (admittedly with a bit of
  unconventional interface). `glibc` depends on it, so we should
  handle it as any other dependency in Nix: make `glibc` depend
  explicitly on `tzdata`.

Other than "it's the Nix way", there is an independent supporting argument:
- 1a. This is easy to do and it fixes some existing issues: incomplete
  handling of `$TZDIR` in NixOS (eg. cron fails to set it) and one
  source of awkwardness of using Nix outside NixOS. In NixOS
  `/etc/zoneinfo` and setting `$TZDIR` becomes unnecessary.

### Main counterarguments

I have identified two main counterarguments:
- 2. If this dependency is added then updating `tzdata` would mean a
  world rebuild. Which is costly in several different ways.
- 4. `tzdata` is not actually like a regular library: at any given
  point there is only one 'correct' set of time zone data.

I find both of these valid and strong counterarguments. But there are also strong counter-counter arguments.

### Counter counterarguments
- 3 (vs. 2). `tzdata` updates could be just bundled together with
  other disruptive changes.

Explanation: If there is any process for updating libc and other core packages and combining these updates to minimize disruptions, then updating `tzdata` could be just added to this process. It's OK to not do `tzdata` updates immediately as new versions come out and even skip some versions (most of its updates are quite minor). Based on the history so far, there wasn't any rigid process for keeping `tzdata` up-to-date that would be compromised by this.
- 5 (vs 4). Sometimes it does make sense to control the effects of
  `tzdata` changes.

Explanation: Some updates to `tzdata` are controversial, politically or otherwise. For example, the 2014b update moved Crimea to main Russian time zone, a move that not everyone agreed with. Generally, `tzdata` updates bring "new features" and "bug fixes" etc. Which do affect the behavior of programs in a way that not everyone agrees with. And just simply makes them non-deterministic. Just like other libraries. (Though I agree that the scale is heavily tilted in the favor of always using the newest `tzdata`).

### Other

Other than these, there were several compromise proposals offered. I will summarize them separately (this is getting too long already).

And, there's Peter's arguments, which I've put separately, because I don't think I will be able to summarize them faithfully, as I am confused about them.
- 6. The current handling of `tzdata` in Nix is good, because it uncovers an implicit dependency between "your program" and tzdata. And with Nix you can handle this dependency properly by fixing what `tzdata` does your program use.

I strongly disagree with the first part of the argument: as I explained before the dependency is between `glibc` and `tzdata`. Peter makes a comparison with depending on _a_ perl being available at `/usr/bin/perl`. Well, the glibc does come with a promise that it will be able to convert date-times with `TZ=America/New_York`, and `$TZDIR` is not even mentioned in the glibc manual!

The second part, where he argues that it is a good idea to control which `tzdata` you depend on, I totally agree with. But, the way to do that _is_ the current proposal. There is nothing done for that currently in Nix (there is `/etc/zoneinfo` in NixOS, which is updated just like in any other linux distribution). And if this dependency is not fixed on the libc level, the other way to do this is by adding wrappers that depend on `tzdata` and export `$TZDIR`. (Should I start adding wrappers for `bash`, `perl`, `apache`, etc? Would those be accepted to Nix? I think that would cause more confusion than the current proposal.) Or you could pass the buck to the user, which is a big no-no for me. I definitely wouldn't want to write a nix expr for a trivial shell script. And you cannot even do it in all cases (eg. apache).

Anyway, if it's not just empty rhetoric that it's bad that "On any random Linux distribution, it's possible to convert a time stamp between two times zones and arrive at result _A_, but when you run the same program again an hour later, it will suddenly result in _B_...", then you should actually support this change! It _will_ fix this, and it's not like it gets in the way of any other solution.

On to compromises in the next post...

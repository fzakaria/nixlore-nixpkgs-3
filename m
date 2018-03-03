From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sat, 03 Mar 2018 15:23:03 +0000
Message-ID: <36229.c370155254@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370155254
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on the idea, as this is on SLNOS TODO list too.

SLNOS motivation: derivations should be lazy (#33057) as this gives a lot of nice bonuses.

But I also completely agree with

> I think some asserts are true sanity checks about argument compatibility, but the rest should switch to meta.

My motivation: I want to fuzz package builds that depend on package options (use flags).

I want to check that all allowed combinations of flags actually build and (eventually) that all disallowed don't.

The latter would be implemented with tests for flags (or combinations of them). Possible tests include:

- checking that configure log mentions the relevant optional buildInput,
- checking that the buildInput is referenced in the output,
- actually testing the feature it provides.

In general, most `assert`s are either of the two kinds:

- the ones that check the logic behind flag values like `assert gtkSupport -> x11Support || waylandSupport`,
- the ones that check that the relevant packages are not `null`s like `assert gtkSupport -> gtk2 != null`.

I think the second kind should simply not exist (https://github.com/NixOS/nixpkgs/issues/35906#issuecomment-369465393). When all derivations are lazy you don't need to `null` them to hide the ones that won't work on a given system, after #33057 you can still access their attributes, hence you don't need to check they are not `null`s anymore. `null`s now just get in the way of debugging actual package dependencies.

Switching the first kind of `assert`s from assert to `broken` is fine for me, but I would prefer we switch to several tiers of those (names are subject to change):

- `meta.makesNoSense` - logically incompatible combination of flags,
- `meta.wontBuild` - building this would fail (should be implied by and eventually equivalent to `makesNoSense`) (this is easy to fuzz),
- `meta.wontRun` - would build, but won't start (ideally, such expressions should fail to build, but there're things that are hard to test in nix, like they require you to run an Xserver or a database) (this can be fuzzed with nixos tests),
- `meta.wontWork` - would build and run, but won't work as you would expect (same thing) (same thing) (maybe this should be squashed with `wontRun`, I'm not yet sure),
- `meta.broken` - broken, but no reason given.

I also would like those to be more verbose than just `bool`s. Say, like `asserts` and `warnings` of NixOS.

Also note that all of this plays really well when you explicitly mark the use flags. Are you still sure you don't want them (#12877. Wink, wink!)?

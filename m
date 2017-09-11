From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Mon, 11 Sep 2017 18:45:15 +0000
Message-ID: <27923.c328621896@nixpkgs.nixlore.dev>
In-Reply-To: <27923@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#issuecomment-328621896
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That *is* done &ndash; the `*.drv` files are quite a lot canonicalized.

Not to any reasonable degree. I just checked. Adding a single empty line
to any shell script in `stdenv/generic` causes a mass rebuild.

I remember stopping myself from fixing typos in comments of expressions
I read (several times) because of the mass rebuild that caused.

> With intensional store I expect we could save the propagation of mass rebuilds in case of bit-equal outputs, but that's a far-away dream...

It also wouldn't work in general for packages because many packages
refer to themselves by `/nix/store` path in their own output. In configs
and man pages, for example.

But we could probably do that for binaries.

Nix could link binaries (and other files too, put they are less
interesting for this discussion) from `/nix/store/<package>/bin` to e.g.
`/nix/store/bin/<hash of the binary>` and resolve
`{pkgs.package}/bin/<binary>` into the latter path instead.

Note that `nix-store --optimise` kinda does the first half already. All
what's left is the resolve and the ability to depend on files (not
packages) by hash. The problem is that nix derivations become dynamic
because you can't compute the output hash without having binaries of the
inputs and so `nix-instantiate` and `nix-store --realise` become a
single thing (or it needs to have evaluation passes or something).

That last part is a hard thing to swallow.

Another possibility that I entertained here is caching the final build
root of the derivation you build. If you trust the build system you
could just dump the results of the `unpackPhase` on top of the results
of the previous build of the same package and hope it will work. It
probably wouldn't, though.

So, I think, ccache is the way to go. Sure, caching more results would
be good, but I see no other realistic and more pure way to do it than
ccache.

By the way.

Another impure thing that would help a lot and could be absolutely
transparent is caching of source repositories. Like, say, fetchgit. Why
refetch it every time when you can just `git fetch` into a local cached
copy and `fetchgit` from it instead?

>> Another common nix artifact I see frequently: * run one `nix-store --realise`, starts working as expected, * run another one with the same derivation, it starts building something too, I would expect it to wait with "no build slots".
>
> These cases always wait on my machine, even in case of using distributed builds.  (iff the hashes are the same)

Try it next time you rebuild the whole system. Build stdenv separately
first so that it won't block on it and then run those two realises.

I get that behavior even without distributed builds.

> We have `ccacheStdenv`, but I have no idea if it has bitrotten or something.

Nah, it's fine. I just built it and it still passes all its tests with
gcc-6. By

>> I'm unsure about a good way to integrate ccache into stdenv myself.
>> ...

I mean

* sure, you can overrideCC like ccacheStdenv does (needs changes to
  nix.conf too because sandbox, but it's tolerable),
* but you can only override stdenv for all packages or selected packages
  and I would like to have "classes" of packages, like all
  `requiredSystemFeatures = [ "big-parallel" ];` to be built with ccache
  or something,
* and some work needs to be done to build stdenv using ccache and I'm
  unsure about how it should be done. How the following plan sounds?

  input: bootstrap-gcc

  stages:
  -> bootstrap-ccache: ccache built by bootstrap-gcc
  -> stage1-gcc built by bootstrap-ccache with bootstrap-gcc
  -> stage2-gcc built by bootstrap-ccache with stage1-gcc
  -> stage2-ccache build by bootstrap-ccache with stage2-gcc

  outputs: stdenv with stage2-gcc
           ccacheStdenv with stage2-ccache with stage2-gcc

* some more work needs to be done to verify it produces same binaries as
  the default stdenv and/or it should never be used for any results that
  get into the binary cache. Because I'm paranoid that evil stuff can be
  done with a ccache hash collision.

> ccache over NFS could be good, but the build farm currently uses a mix of slaves that aren't co-located, so each compiler invocation would necessarily induce a noticeable latency.  That might not be a problem by itself, but I expect it would be more fragile and we would probably want to increase the load, as much more waiting for network would be expected.

Well, yeah. Single ccache cache wouldn't work well with that. But you
could setup one cache per location and make hydra prefer putting
"similar" derivations (package name without version) to machines in the
"same" location (sharing ccache) when possible.

Or maybe there's some good hierarchical caching filesystem I don't know
about. Something like AFS, but hierarchical and with file locking.

> *We might even serve the ccache, similarly to current binary cache. (!!)*

That could be cool, but the feasibility of it needs actual latency
measurements.

From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per package CPU optimized CFLAGS
Date: Fri, 08 Feb 2013 07:51:21 +0000
Message-ID: <305.c13280260@nixpkgs.nixlore.dev>
In-Reply-To: <305@nixpkgs.nixlore.dev>
References: <305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305#issuecomment-13280260
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Danny Wilson notifications@github.com writes:

> Optionally compiling certain packages optimized for your CPU, in a pure way allowing
> the nix store to be shared across machines would be very nice to have.

I agree this would be nice, but I think the "price" of doing this can be
very high. Mainly because of reverse-dependencies.

As an example, think of ffmpeg. It has a lot of optional functionality
(translating into configure flags) which you can enable through
"ffmpeg.override {flag1 = true; flag2 = false;}". This has the same
impact as changing cflags, namely: it requires a rebuild from source.

Now, you have 2 options:
- install ffmpeg-with-your-flags into your user/system environment.
  Now, using "ffmpeg" from your shell will use the customized version.
  But packages on your system that depend on ffmpeg (video players,
  editing, encoding tools, perhaps your full desktop environment
  (through gstreamer), will still be using the default version.
  If this is all you need (optimizing an application that gets used
  directly), then this is cheap
- override the default ffmpeg in nixpkgs with the custom version.
  This can still be done in ~/.nixpkgs/config.nix
  Now, every package on your system will use the customized/optimized
  ffmpeg. But as a result of how nix works, this requires all these
  packages to be rebuilt from source. So if the package you want to
  optimize is a heavily-used library (like gtk+ or openssl, zlib), this
  will rebuild your entire system. This is not just a 1-time job, as
  everything you install afterwards (that depends on your optimized
  package) won't be able to use the channel's binary packages and build
  from source as well. Upgrading nixos will probably become a task that
  takes some time. And because of nix's thoroughness, this is not just
  for libraries/binaries (that are linked), but for interpreted
  shell/perl/python scripts as well (runtime or buildtime scripts), so
  optimizing bash system-wide is probably not a good idea. 

There are some proposals to allow "impure patching" replacing a
dependency of a store path with a drop-in-replacement. The main usecase
would be fast security patches (for example to openssl), without having
to wait for the build farm to rebuild each and every package.
Probably this CFLAGS usecase can benefit from such a feature as well.
However, using it is impure, and there is no way to determine if a
replacement is really a 100% drop-in-replacement.

A better solution might be to have a system-wide optimization "profile",
and have the build farm (or volunteers) build stuff for certain sets of
popular profiles (core2, corei7, ...) so it's available from (custom)
channels. But as this leads to a lot of extra build-time and disk space
usage, the performance-gains would have to be worth it (not just 1 or
2%). I would be interested to see some benchmarks for a system that was
built from scratch with cpu-specific optimizations (starting as low as
glibc).

> Discussion on the mailinglist:
> http://lists.science.uu.nl/pipermail/nix-dev/2013-February/010604.html
> 
> —
> Reply to this email directly or view it on GitHub.
> 
> *

From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per package CPU optimized CFLAGS
Date: Fri, 08 Feb 2013 14:54:11 +0000
Message-ID: <305.c13293536@nixpkgs.nixlore.dev>
In-Reply-To: <305@nixpkgs.nixlore.dev>
References: <305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305#issuecomment-13293536
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Feb 8, 2013 at 9:41 AM, Danny Wilson notifications@github.comwrote:

> By making it per package, the price can be kept under control. My personal
> use case would be to compile an optimized webserver and database for
> example, not glibc or even the entire system. For heavily used processes,
> every extra percentage gained is pretty much a 'free' server upgrade.
> 
> I see your point, but what I tried to explain is that
> massive-rebuild-issues are not so much per-package/system-wide related.
> They are related to whether or not you want to replace a package in nixpkgs
> with an optimized version.

Judging by the syntax you proposed in the original discussion, this is what
you aim for (per system of course).
"nixpkgs.config.servers.http.nginx.optimize_cflags = true;"

This would have the effect that the expression for nginx evaluates to some
optimized version.
In stalling it, or any package depending on it, would become from-source.
This is not a problem for nginx, but it might be for a database such as
mysql/postgres.
On my (desktop) system, this would rebuild all qt/kde applications, because
qt depends on it.

The alternative is to not override nixpkgs (not use nixpkgs.config), but
just create an optimized copy.
If you install packages "the collection way" [1], or
use environment.systemPackages in configuration.nix, this would look
something like: (pkgs.mysql.override { optimize_cflags = true; }) or
(pkgs.mysql.override { stdenv = stdenv_cpu_optimizations; }). This would
give you a system with just that package optimized.

However, _everything_ else on the system (if anything) that depends on such
a package, will be using the "default copy".
This is not a problem for an application such as nginx, which probably
doesn't have other packages depending on it, but will be for things like
mysql, which are not just an application, but provide libraries too.
You would end up with an optimized mysql server instance, while clients
such as php will still be using the non-optimized mysql client libraries on
the same system. While this might be ok, it is probably not what you
expected.

So, although I would like this ability (building an optimized package),
exposing it through an easy boolean would probably lead to users that are
less familiar with nix's workings shooting themselves in the foot.

> However if you do end up recompiling half the system, it might be
> interesting to have every package depending on the package you want
> optimized also be optimized while you're at it. So when setting ffmpeg to
> optimized, have the packages depending on it be optimized as well.
> 
> As optimizations will probably be applied through stdenv (the environment
> used during package builds), this would mean that the "stdenv" input for a
> package expression needs to depend on the stdenv used by all other inputs.
> If any of them is stdenv_optimized, it will resolve to stdenv_optimized as
> well, otherwise it needs to resolve to the default stdenv.
> While this can probably be done through the callpackage mechanism (but
> still be very hacky in case of optional dependencies), I think it
> complicates/obscures things too much.
> 
>  Here are some (older) benchmarks comparing Gentoo optimized packages with
> Ubuntu 9: http://www.linux-mag.com/id/7715/2/
> 
> Nice, quite a few areas of impact, although the overall conclusion does not
> spark me into using optimizations.
> Also, this is comparing 32bit architecture optimizations. As a lot of extra
> instructions/capabilities were added from i486 upto the core2, I would
> expect optimizations to really make a difference there.
> On x86_64, however, I'm pretty sure gcc already uses most of these features
> by default (as there has never been an x86_64 without MMX or SSE). So
> optimizations for x86_64 would only help enabling features/instructions
> that exist now (on latest i7), but not on the original athlon64.

Would still be interesting to see how 64bit developed since it's early days
:)

>  —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/305#issuecomment-13281439.

[1] http://nixos.org/wiki/Howto_keep_multiple_packages_up_to_date_at_once

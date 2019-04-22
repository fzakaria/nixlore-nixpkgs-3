From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils-8.31 is broken on musl
Date: Mon, 22 Apr 2019 15:28:34 +0000
Message-ID: <59934.c485449965@nixpkgs.nixlore.dev>
In-Reply-To: <59934@nixpkgs.nixlore.dev>
References: <59934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59934#issuecomment-485449965
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 20 Apr 2019 14:08:46 -0700, Matthew Bauer <notifications@github.com> wrote:
> ## Issue description
>
> /cc @dtzWill
>
> This appears to be some issue introduced in coreutils 8.31. The log result is:

I looked into this a bit yesterday.

As I recall, it impacts all cross-compilation with musl.

Recent gnulib has commits for cross-compiling musl, including specifying
proper results for `strtod` and many others.

The commit date is 2019-03-23 (!), which makes me wonder why this hasn't
caused more problems in the past.

Commit: 453ff940449bbbde9ec00f0bbf82a359c5598fc7

http://git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=453ff940449bbbde9ec00f0bbf82a359c5598fc7

----

Fixing this:

* coreutils' latest git has updated to a version of gnulib containing the above
  commit, but this can't be trivially used as a patch since the
  tarball doesn't actually contain gnulib but is generated from such
  (a process I'm unfamiliar with, or might as well be since I've
  forgotten :)).
  This might be easy to regenerate and patch or something, don't know.

* We could force the correct value for the configure test here,
  but I think this is asking for trouble if we don't also go through
  all of the other values/tests to ensure they are as they should be--
  having wrong values for these may not break the build but behave
  incorrectly at runtime.  This doesn't seem like a trivial task,
  nor is it one we want to maintain in the future.

Hope this helps, apologies that I can't look into this further in the
near future.

>
> ```
> /nix/store/3gpwl9qq007w9dxn09nw9rj0jwpywp50-aarch64-unknown-linux-musl-binutils-2.31.1/bin/aarch64-unknown-linux-musl-ld: lib/libcoreutils.a(strtold.o):/build/coreutils-8.31/lib/strtod.c:305: multiple definition of `minus_zero'; lib/libcoreutils.a(strtod.o):/build/coreutils-8.31/lib/strtod.c:305: first defined here
> ```
>
> Job is here:
>
> https://hydra.nixos.org/job/nixpkgs/cross-trunk/aarch64-musl.coreutils.x86_64-linux
>
> ### Steps to reproduce
>
>
>
> ## Technical details
>
> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
> results.
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/59934Non-text part: text/html

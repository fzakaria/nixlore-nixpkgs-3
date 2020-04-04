From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Sat, 04 Apr 2020 11:12:32 +0000
Message-ID: <83247.c609012855@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#issuecomment-609012855
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 03:55 04.04.20, Alyssa Ross wrote:
> Having built my own patched Firefox for ages, I see this sort of build
> failure all the time. A good signal it’s a memory issue is to build
> with fewer cores (`--option cores`). If it works with fewer cores, it
> was probably a memory issue. (With other packages, this would be more
> a sign of parallelism bugs, but with Firefox, it’s usually memory. We
> can be somewhat confident of that by using a smaller but still large
> number of cores. For example, I usually get a build failure with 48
> cores, but it’s always fine with 24.)

For a long time that was an issue due to how the build system did
produces outputs. THese days it is likely just the amount of scratch
space and RAM that has to be available during the compilation. On a
system with 16GB RAM you can't build Firefox on tmpfs (at least not
straight forward/with the defaults).

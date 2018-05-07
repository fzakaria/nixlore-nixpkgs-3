From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setup hooks are polluting NIX_LDFLAGS
Date: Mon, 07 May 2018 01:43:51 +0000
Message-ID: <40046.c386935219@nixpkgs.nixlore.dev>
In-Reply-To: <40046@nixpkgs.nixlore.dev>
References: <40046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40046#issuecomment-386935219
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the "theory" behind this is to normalize different C standard libraries. Glibc provides a ton of nonstandard symbols bundled into libc (libiconv & libintl stuff). Since most of our packages assume they are running Glibc/Linux, they will assume those symbols will be provided by libc & not pass the needed flags. Ideally, we could "strip" those out of Glibc, but this can get complicated & the long legacy of Glibc in free software means we will break lots of otherwise good software. So instead, we provide the ```-l``` flag automatically when we know the libc will not provide it through the setup hook.

I really want to figure out why there are so many NIX_LDFLAGS. My understanding is the setup hook should only be run once for each time it is listed as a dependency (also another for each package that propagates it). This is probably effecting anything that uses ```addEnvHooks``` & appends to an export variable.

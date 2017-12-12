From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Tue, 12 Dec 2017 09:51:56 +0000
Message-ID: <32552.c351000666@nixpkgs.nixlore.dev>
In-Reply-To: <32552@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#issuecomment-351000666
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. It's just that `set -u` requires updating other generated code too. For example, here is a `help2man` wrapper:
```
#! /nix/store/zqai548xp3bvx3xmf5fwzvzwl5hahbpc-bash-4.4-p12/bin/bash -eu
declare -a extraFlagsArray=()
export PERL5LIB='/nix/store/m27n9axhax012ibw5xfas6x06j3b4r6w-perl-LocaleGettext-1.05/lib/perl5/site_perl'${PERL5LIB:+':'}$PERL5LIB
set +u
exec -a '$0' '/nix/store/nxkjvl83yychchgwkjgkfksgbwai7ynd-help2man-1.47.5/bin/.help2man-wrapped' "${extraFlagsArray[@]}" "$@"
set -u
```
I have pushed the fixes. (But I'm still not sure that `set -u` is a good idea.)

2. I have noticed that on parse errors the new wrapper enters an infinite loop (because e.g. with `makeWrapper bin wrap --prefix p v`, `shift 4` has no effect when there are 3 arguments remaining). Could you fix this?

3. I remember there was an issue that requested support for makeWrapper not to check if the executable exists, but I can't find it now. It would be good to solve it here too (if it is found).

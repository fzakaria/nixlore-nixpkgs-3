From: "jgm" <jgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sat, 21 Jul 2018 16:35:21 +0000
Message-ID: <43795.c406808346@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406808346
X-GitHub-Login: jgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Niklas Hambüchen <notifications@github.com> writes:

> Update:
>
>       * [x] `pandoc` (CC @jgm)
>           * [working](https://github.com/nh2/static-haskell-nix/blob/master/survey/default.nix#L335) but this [`hslua` test case segfault](https://github.com/hslua/hslua/issues/67) might mean some functionality will crash
>

Another known limitation with the statically
compiled pandoc is that lua filters it runs
can't load binary lua modules (e.g. lpeg.so).

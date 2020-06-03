From: "tolbrino" <tolbrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR23: init at 23.0.2
Date: Wed, 03 Jun 2020 17:53:53 +0000
Message-ID: <87738.c638361620@nixpkgs.nixlore.dev>
In-Reply-To: <87738@nixpkgs.nixlore.dev>
References: <87738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87738#issuecomment-638361620
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just started `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 87738"`
> 
> Got error:
> 
> ```
> builder for '/nix/store/x21qvmbhj7sncjlgih854cqqyjh60i69-ejabberd-20.03.drv' failed with exit code 2; last 10 log lines:
>   Compiling c_src/ets_cache.c
>   /nix/store/0x8pbk0578knfpxf9gbl0lhmpynh2947-binutils-2.31.1/bin/ld: cannot find -lerl_interface
>   collect2: error: ld returned 1 exit status
>   ERROR: sh(gcc c_src/ets_cache.o $LDFLAGS -shared  -L"/nix/store/98cacpyxklif2zmlk57hs93lvjzg47nn-erlang-23.0.2/lib/erlang/lib/erl_interface-4.0/lib" -lerl_interface -lei -o priv/lib/ets_cache.so)
>   failed with return code 1 and the following output:
>   /nix/store/0x8pbk0578knfpxf9gbl0lhmpynh2947-binutils-2.31.1/bin/ld: cannot find -lerl_interface
>   collect2: error: ld returned 1 exit status
> 
>   ERROR: compile failed while processing /build/ejabberd-20.03/deps/cache_tab: rebar_abort
>   make: *** [Makefile:112: deps/.built] Error 1
> ```

This is an issue quite a few Erlang application run into. For `ejabberd` specifically they are fixed in `master`, see https://github.com/processone/ejabberd/issues/3282

I don't know what the process was so far, but since `ejabberd` seems to be using the latest release, I guess it shouldn't be updated until its next release.

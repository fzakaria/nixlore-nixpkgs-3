From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.46 -> 2.47
Date: Fri, 17 Aug 2018 15:37:24 +0000
Message-ID: <45273.c413904542@nixpkgs.nixlore.dev>
In-Reply-To: <45273@nixpkgs.nixlore.dev>
References: <45273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45273#issuecomment-413904542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45273&attempt_id=d3625023-60fc-4d88-8f47-53248db36dda)

Attempted: asymptote

Partial log (click to expand)
```
/nix/store/lc80w4v3nfl1l4f7b5gqs5liipkvx73h-boehm-gc-7.6.6-dev/include/gc/gc_allocator.h:118:5: note: candidate constructor not viable: no known conversion from 'std::__1::__tree<std::__1::__value_type<const sym::symbol, trans::tyEntry *>, std::__1::__map_value_compare<const sym::symbol, std::__1::__value_type<const sym::symbol, trans::tyEntry *>, std::__1::less<const sym::symbol>, true>, gc_allocator<std::__1::__value_type<const sym::symbol, trans::tyEntry *> > >::allocator_type' (aka 'gc_allocator<std::__1::__value_type<const sym::symbol, trans::tyEntry *> >') to 'const gc_allocator<std::__1::pair<const sym::symbol, trans::tyEntry *> > &' for 1st argument
    gc_allocator(const gc_allocator&) throw() {}
    ^
/nix/store/ab07pdqrpdw3vadwbzazvb4pwdkgafqb-libc++-5.0.2/include/c++/v1/memory:1558:69: note: passing argument to parameter '__a' here
        select_on_container_copy_construction(const allocator_type& __a)
                                                                    ^
1 error generated.
make: *** [Makefile:332: settings.o] Error 1
builder for '/nix/store/b9c6sdl30jv56kvpxbm7w3alx82f87w2-asymptote-2.47.drv' failed with exit code 2
error: build of '/nix/store/b9c6sdl30jv56kvpxbm7w3alx82f87w2-asymptote-2.47.drv' failed
```

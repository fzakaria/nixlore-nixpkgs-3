From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: 2.44 -> 2.46
Date: Thu, 09 Aug 2018 03:41:02 +0000
Message-ID: <44806.c411626883@nixpkgs.nixlore.dev>
In-Reply-To: <44806@nixpkgs.nixlore.dev>
References: <44806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44806#issuecomment-411626883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44806&attempt_id=e131a5d4-62da-458b-8089-eb9a74a6be1b)

Attempted: asymptote

Partial log (click to expand)
```
/nix/store/7lf4mq6kpl7m0dn6s3n2hnvl3p55afr5-boehm-gc-7.6.6-dev/include/gc/gc_allocator.h:118:5: note: candidate constructor not viable: no known conversion from 'std::__1::__tree<std::__1::__value_type<const sym::symbol, trans::tyEntry *>, std::__1::__map_value_compare<const sym::symbol, std::__1::__value_type<const sym::symbol, trans::tyEntry *>, std::__1::less<const sym::symbol>, true>, gc_allocator<std::__1::__value_type<const sym::symbol, trans::tyEntry *> > >::allocator_type' (aka 'gc_allocator<std::__1::__value_type<const sym::symbol, trans::tyEntry *> >') to 'const gc_allocator<std::__1::pair<const sym::symbol, trans::tyEntry *> > &' for 1st argument
    gc_allocator(const gc_allocator&) throw() {}
    ^
/nix/store/4850ibf30qpr5nx81hc94r4npyqd76sz-libc++-5.0.2/include/c++/v1/memory:1558:69: note: passing argument to parameter '__a' here
        select_on_container_copy_construction(const allocator_type& __a)
                                                                    ^
1 error generated.
make: *** [Makefile:332: settings.o] Error 1
builder for '/nix/store/7gqsalfqagcpcfi6agznwdifmfkpclwa-asymptote-2.46.drv' failed with exit code 2
error: build of '/nix/store/7gqsalfqagcpcfi6agznwdifmfkpclwa-asymptote-2.46.drv' failed
```

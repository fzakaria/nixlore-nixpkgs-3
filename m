From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehm-gc, libatomic_ops: 7.6.0 -> 7.6.2
Date: Fri, 26 Jan 2018 07:57:06 +0000
Message-ID: <33810.c360709342@nixpkgs.nixlore.dev>
In-Reply-To: <33810@nixpkgs.nixlore.dev>
References: <33810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33810#issuecomment-360709342
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.  Looks like this version (7.6.2) is now the expected version on latest
git:

https://github.com/vectorgraphics/asymptote/commit/952dec232e3ea77e820297f38f338fab360186fd

So hopefully there is a fix upstream already, or it's time to file a bug
report!

On Fri, Jan 26, 2018, 3:27 PM Vincent Laporte <notifications@github.com>
wrote:

> This breaks asymptote on darwin:
>
> clang++ -Wall -DHAVE_CONFIG_H -D_FILE_OFFSET_BITS=64 -DUSEGC  -D_THREAD_SAFE -pthread -DFFTWPP_SINGLE_THREAD  -std=c++11 -g -O3 -I. -I/nix/store/s9p77paw85dcs0bp1n48s12cha309czy-asymptote-2.41/include/gc -I/usr/include/gc -o settings.o -c settings.cc
> In file included from settings.cc:18:
> In file included from ./common.h:35:
> In file included from ./memory.h:13:
> /nix/store/942hw6bhnppjqy7szdyfrr0fiiaj7818-libc++-4.0.1/include/c++/v1/map:1577:27: error: no matching member function for call to 'select_on_container_copy_construction'
>           __alloc_traits::select_on_container_copy_construction(__m.__tree_.__alloc()))
>           ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> ./memory.h:146:14: note: in instantiation of member function 'std::__1::multimap<const sym::symbol, trans::tyEntry *, std::__1::less<const sym::symbol>, gc_allocator<std::__1::pair<const sym::symbol, trans::tyEntry *> > >::multimap' requested here
> GC_CONTAINER(multimap);
>              ^
> ./env.h:61:8: note: in instantiation of member function 'sym::table<trans::tyEntry *>::collapseScope' requested here
>     te.collapseScope(); ve.collapseScope();
>        ^
> /nix/store/942hw6bhnppjqy7szdyfrr0fiiaj7818-libc++-4.0.1/include/c++/v1/memory:1582:9: note: candidate function not viable: no known conversion from 'gc_allocator<std::__1::__value_type<const sym::symbol, trans::tyEntry *>>' to 'const gc_allocator<std::__1::pair<const sym::symbol, trans::tyEntry *>>' for 1st argument
>         select_on_container_copy_construction(const allocator_type& __a)
>         ^
> /nix/store/942hw6bhnppjqy7szdyfrr0fiiaj7818-libc++-4.0.1/include/c++/v1/memory:1723:9: note: candidate function not viable: requires 2 arguments, but 1 was provided
>         select_on_container_copy_construction(true_type, const allocator_type& __a)
>         ^
> /nix/store/942hw6bhnppjqy7szdyfrr0fiiaj7818-libc++-4.0.1/include/c++/v1/memory:1727:9: note: candidate function not viable: requires 2 arguments, but 1 was provided
>         select_on_container_copy_construction(false_type, const allocator_type& __a)
>         ^
> 1 error generated.
> make: *** [Makefile:318: settings.o] Error 1
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/33810#issuecomment-360695550>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAx4sl3emrQiR2CGlqqWygcAOvFBEsWnks5tOXBhgaJpZM4Rc-mD>
> .
>

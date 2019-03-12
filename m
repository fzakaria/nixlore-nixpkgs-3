From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.36 -> 1.38.28
Date: Tue, 12 Mar 2019 16:20:44 +0000
Message-ID: <56406.c472071916@nixpkgs.nixlore.dev>
In-Reply-To: <56406@nixpkgs.nixlore.dev>
References: <56406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56406#issuecomment-472071916
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I fixed the homeless-shelter thing again, different error with this commit's emscripten.
```bash
mkdir -p www/wasm
make -C client_cpp
make[1]: Entering directory '/build/go/src/github.com/bakape/meguca/client_cpp'
rm -f *.wasm *.wast *.js *.wasm.map *.js
make -C brunhild
make[2]: Entering directory '/build/go/src/github.com/bakape/meguca/client_cpp/brunhild'
emcc view.cc -o view.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc util.cc -o util.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc mutations.cc -o mutations.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc node.cc -o node.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc events.cc -o events.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc init.cc -o init.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emscripten:INFO: generating system asset: is_vanilla.txt... (this will be cached in "/build/.emscripten_cache/is_vanilla.txt" for subsequent builds)
emscripten:INFO:  - ok
In file included from node.cc:1:
In file included from ./node.hh:3:
In file included from ./util.hh:4:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/string:477:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/string_view:176:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/__string:56:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/algorithm:643:
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1860:58: error: destructor called on non-final 'brunhild::Node' that has virtual functions but non-virtual destructor [-Werror,-Wdelete-non-virtual-dtor]
    _LIBCPP_INLINE_VISIBILITY void destroy(pointer __p) {__p->~_Tp();}
                                                         ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1727:18: note: in instantiation of member function 'std::__2::allocator<brunhild::Node>::destroy' requested here
            {__a.destroy(__p);}
                 ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1595:14: note: in instantiation of function template specialization 'std::__2::allocator_traits<std::__2::allocator<brunhild::Node> >::__destroy<brunhild::Node>' requested here
            {__destroy(__has_destroy<allocator_type, _Tp*>(), __a, __p);}
             ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/vector:413:25: note: in instantiation of function template specialization 'std::__2::allocator_traits<std::__2::allocator<brunhild::Node> >::destroy<brunhild::Node>' requested here
        __alloc_traits::destroy(__alloc(), _VSTD::__to_raw_pointer(--__soon_to_be_end));
                        ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/vector:356:29: note: in instantiation of member function 'std::__2::__vector_base<brunhild::Node, std::__2::allocator<brunhild::Node> >::__destruct_at_end' requested here
    void clear() _NOEXCEPT {__destruct_at_end(__begin_);}
                            ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/vector:441:9: note: in instantiation of member function 'std::__2::__vector_base<brunhild::Node, std::__2::allocator<brunhild::Node> >::clear' requested here
        clear();
        ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/iterator:1425:74: note: in instantiation of member function 'std::__2::__vector_base<brunhild::Node, std::__2::allocator<brunhild::Node> >::~__vector_base' requested here
    template <class _Tp, class _Alloc> friend class _LIBCPP_TEMPLATE_VIS vector;
                                                                         ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1860:64: note: qualify call to silence this warning
    _LIBCPP_INLINE_VISIBILITY void destroy(pointer __p) {__p->~_Tp();}
                                                               ^
1 error generated.
shared:ERROR: compiler frontend failed to generate LLVM bitcode, halting
make[2]: *** [Makefile:10: node.bc] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from view.cc:1:
In file included from ./view.hh:3:
In file included from ./events.hh:3:
In file included from ./../src/../brunhild/node.hh:3:
In file included from ./util.hh:4:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/string:477:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/string_view:176:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/__string:56:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/algorithm:643:
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1860:58: error: destructor called on non-final 'brunhild::Node' that has virtual functions but non-virtual destructor [-Werror,-Wdelete-non-virtual-dtor]
    _LIBCPP_INLINE_VISIBILITY void destroy(pointer __p) {__p->~_Tp();}
                                                         ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1727:18: note: in instantiation of member function 'std::__2::allocator<brunhild::Node>::destroy' requested here
            {__a.destroy(__p);}
                 ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1595:14: note: in instantiation of function template specialization 'std::__2::allocator_traits<std::__2::allocator<brunhild::Node> >::__destroy<brunhild::Node>' requested here
            {__destroy(__has_destroy<allocator_type, _Tp*>(), __a, __p);}
             ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/vector:413:25: note: in instantiation of function template specialization 'std::__2::allocator_traits<std::__2::allocator<brunhild::Node> >::destroy<brunhild::Node>' requested here
        __alloc_traits::destroy(__alloc(), _VSTD::__to_raw_pointer(--__soon_to_be_end));
                        ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/vector:356:29: note: in instantiation of member function 'std::__2::__vector_base<brunhild::Node, std::__2::allocator<brunhild::Node> >::__destruct_at_end' requested here
    void clear() _NOEXCEPT {__destruct_at_end(__begin_);}
                            ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/vector:441:9: note: in instantiation of member function 'std::__2::__vector_base<brunhild::Node, std::__2::allocator<brunhild::Node> >::clear' requested here
        clear();
        ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/iterator:1425:74: note: in instantiation of member function 'std::__2::__vector_base<brunhild::Node, std::__2::allocator<brunhild::Node> >::~__vector_base' requested here
    template <class _Tp, class _Alloc> friend class _LIBCPP_TEMPLATE_VIS vector;
                                                                         ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1860:64: note: qualify call to silence this warning
    _LIBCPP_INLINE_VISIBILITY void destroy(pointer __p) {__p->~_Tp();}
                                                               ^
1 error generated.
shared:ERROR: compiler frontend failed to generate LLVM bitcode, halting
make[2]: *** [Makefile:10: view.bc] Error 1
In file included from events.cc:1:
In file included from ./events.hh:3:
In file included from ./node.hh:3:
In file included from ./util.hh:4:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/string:477:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/string_view:176:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/__string:56:
In file included from /nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/algorithm:643:
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1860:58: error: destructor called on non-final 'brunhild::Node' that has virtual functions but non-virtual destructor [-Werror,-Wdelete-non-virtual-dtor]
    _LIBCPP_INLINE_VISIBILITY void destroy(pointer __p) {__p->~_Tp();}
                                                         ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1727:18: note: in instantiation of member function 'std::__2::allocator<brunhild::Node>::destroy' requested here
            {__a.destroy(__p);}
                 ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1595:14: note: in instantiation of function template specialization 'std::__2::allocator_traits<std::__2::allocator<brunhild::Node> >::__destroy<brunhild::Node>' requested here
            {__destroy(__has_destroy<allocator_type, _Tp*>(), __a, __p);}
             ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/vector:413:25: note: in instantiation of function template specialization 'std::__2::allocator_traits<std::__2::allocator<brunhild::Node> >::destroy<brunhild::Node>' requested here
        __alloc_traits::destroy(__alloc(), _VSTD::__to_raw_pointer(--__soon_to_be_end));
                        ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/vector:356:29: note: in instantiation of member function 'std::__2::__vector_base<brunhild::Node, std::__2::allocator<brunhild::Node> >::__destruct_at_end' requested here
    void clear() _NOEXCEPT {__destruct_at_end(__begin_);}
                            ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/vector:441:9: note: in instantiation of member function 'std::__2::__vector_base<brunhild::Node, std::__2::allocator<brunhild::Node> >::clear' requested here
        clear();
        ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/iterator:1425:74: note: in instantiation of member function 'std::__2::__vector_base<brunhild::Node, std::__2::allocator<brunhild::Node> >::~__vector_base' requested here
    template <class _Tp, class _Alloc> friend class _LIBCPP_TEMPLATE_VIS vector;
                                                                         ^
/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/system/include/libcxx/memory:1860:64: note: qualify call to silence this warning
    _LIBCPP_INLINE_VISIBILITY void destroy(pointer __p) {__p->~_Tp();}
                                                               ^
1 error generated.
shared:ERROR: compiler frontend failed to generate LLVM bitcode, halting
make[2]: *** [Makefile:10: events.bc] Error 1
make[2]: Leaving directory '/build/go/src/github.com/bakape/meguca/client_cpp/brunhild'
make[1]: *** [Makefile:21: all] Error 2
make[1]: Leaving directory '/build/go/src/github.com/bakape/meguca/client_cpp'
make: *** [Makefile:26: wasm] Error 2
builder for '/nix/store/p5kap6knai1r54hm9rjca5bpjhpdpklk-meguca-unstable-2019-03-12.drv' failed with exit code 2
error: build of '/nix/store/p5kap6knai1r54hm9rjca5bpjhpdpklk-meguca-unstable-2019-03-12.drv' failed
```

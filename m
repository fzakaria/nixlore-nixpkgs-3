From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gcc fails to build on OS X
Date: Thu, 01 Sep 2016 03:16:49 +0000
Message-ID: <6148.c243964810@nixpkgs.nixlore.dev>
In-Reply-To: <6148@nixpkgs.nixlore.dev>
References: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148#issuecomment-243964810
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the output without --disable-bootstrap:
```
In file included from /private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/stringfwd.h:40:0,
                 from /private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:39,
                 from /nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:34,
                 from /nix/store/kia5ixq75mj3668mmm87dvb1maylj22p-isl-0.14.1/include/isl/val_gmp.h:4,
                 from ../../gcc-5.4.0/gcc/graphite-isl-ast-to-gimple.c:35:
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/memoryfwd.h:63:3: error: template with C linkage
   template<typename>
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/memoryfwd.h:66:3: error: template specialization with C linkage
   template<>
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/memoryfwd.h:70:3: error: template with C linkage
   template<typename, typename>
   ^
In file included from /private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:39:0,
                 from /nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:34,
                 from /nix/store/kia5ixq75mj3668mmm87dvb1maylj22p-isl-0.14.1/include/isl/val_gmp.h:4,
                 from ../../gcc-5.4.0/gcc/graphite-isl-ast-to-gimple.c:35:
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/stringfwd.h:52:3: error: template with C linkage
   template<class _CharT>
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/stringfwd.h:55:3: error: template specialization with C linkage
   template<> struct char_traits<char>;
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/stringfwd.h:58:3: error: template specialization with C linkage
   template<> struct char_traits<wchar_t>;
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/stringfwd.h:69:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT>,
   ^
In file included from /private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:40:0,
                 from /nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:34,
                 from /nix/store/kia5ixq75mj3668mmm87dvb1maylj22p-isl-0.14.1/include/isl/val_gmp.h:4,
                 from ../../gcc-5.4.0/gcc/graphite-isl-ast-to-gimple.c:35:
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/postypes.h:111:3: error: template with C linkage
   template<typename _StateT>
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/postypes.h:214:3: error: template with C linkage
   template<typename _StateT>
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/bits/postypes.h:219:3: error: template with C linkage
   template<typename _StateT>
   ^
In file included from /nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:34:0,
                 from /nix/store/kia5ixq75mj3668mmm87dvb1maylj22p-isl-0.14.1/include/isl/val_gmp.h:4,
                 from ../../gcc-5.4.0/gcc/graphite-isl-ast-to-gimple.c:35:
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:76:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:79:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:82:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:85:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:88:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:94:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT>,
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:98:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT>,
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:102:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT>,
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:106:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT>,
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:112:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:115:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:118:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:121:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:124:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/prev-x86_64-apple-darwin15.6.0/libstdc++-v3/include/iosfwd:127:3: error: template with C linkage
   template<typename _CharT, typename _Traits = char_traits<_CharT> >
   ^
In file included from /nix/store/kia5ixq75mj3668mmm87dvb1maylj22p-isl-0.14.1/include/isl/val_gmp.h:4:0,
                 from ../../gcc-5.4.0/gcc/graphite-isl-ast-to-gimple.c:35:
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2283:71: error: conflicting declaration of C function 'std::ostream& operator<<(std::ostream&, mpq_srcptr)'
 __GMP_DECLSPEC_XX std::ostream& operator<< (std::ostream &, mpq_srcptr);
                                                                       ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2282:33: note: previous declaration 'std::ostream& operator<<(std::ostream&, mpz_srcptr)'
 __GMP_DECLSPEC_XX std::ostream& operator<< (std::ostream &, mpz_srcptr);
                                 ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2284:71: error: conflicting declaration of C function 'std::ostream& operator<<(std::ostream&, mpf_srcptr)'
 __GMP_DECLSPEC_XX std::ostream& operator<< (std::ostream &, mpf_srcptr);
                                                                       ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2283:33: note: previous declaration 'std::ostream& operator<<(std::ostream&, mpq_srcptr)'
 __GMP_DECLSPEC_XX std::ostream& operator<< (std::ostream &, mpq_srcptr);
                                 ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2284:71: error: conflicting declaration of C function 'std::ostream& operator<<(std::ostream&, mpf_srcptr)'
 __GMP_DECLSPEC_XX std::ostream& operator<< (std::ostream &, mpf_srcptr);
                                                                       ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2282:33: note: previous declaration 'std::ostream& operator<<(std::ostream&, mpz_srcptr)'
 __GMP_DECLSPEC_XX std::ostream& operator<< (std::ostream &, mpz_srcptr);
                                 ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2286:68: error: conflicting declaration of C function 'std::istream& operator>>(std::istream&, mpq_ptr)'
 __GMP_DECLSPEC_XX std::istream& operator>> (std::istream &, mpq_ptr);
                                                                    ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2285:33: note: previous declaration 'std::istream& operator>>(std::istream&, mpz_ptr)'
 __GMP_DECLSPEC_XX std::istream& operator>> (std::istream &, mpz_ptr);
                                 ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2287:68: error: conflicting declaration of C function 'std::istream& operator>>(std::istream&, mpf_ptr)'
 __GMP_DECLSPEC_XX std::istream& operator>> (std::istream &, mpf_ptr);
                                                                    ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2286:33: note: previous declaration 'std::istream& operator>>(std::istream&, mpq_ptr)'
 __GMP_DECLSPEC_XX std::istream& operator>> (std::istream &, mpq_ptr);
                                 ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2287:68: error: conflicting declaration of C function 'std::istream& operator>>(std::istream&, mpf_ptr)'
 __GMP_DECLSPEC_XX std::istream& operator>> (std::istream &, mpf_ptr);
                                                                    ^
/nix/store/d1ycid8cl2hf6dm3hp2jdx3rzhcnzjj2-gmp-6.1.1-dev/include/gmp.h:2285:33: note: previous declaration 'std::istream& operator>>(std::istream&, mpz_ptr)'
 __GMP_DECLSPEC_XX std::istream& operator>> (std::istream &, mpz_ptr);
                                 ^
make[3]: *** [Makefile:1065: graphite-isl-ast-to-gimple.o] Error 1
rm gcc.pod
make[3]: Leaving directory '/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build/gcc'
make[2]: *** [Makefile:4436: all-stage2-gcc] Error 2
make[2]: Leaving directory '/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build'
make[1]: *** [Makefile:19148: stage2-bubble] Error 2
make[1]: Leaving directory '/private/var/folders/7t/4vz31njj37b8y_bg6z3t7tk00000gn/T/nix-build-gcc-5.4.0.drv-0/build'
make: *** [Makefile:19344: bootstrap] Error 2
```

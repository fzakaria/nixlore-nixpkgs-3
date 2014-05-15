From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gmp 5.1.3 won't build on darwin
Date: Thu, 15 May 2014 07:35:02 +0000
Message-ID: <2651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2651
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -i gmp
replacing old `gmp-5.1.3'
installing `gmp-5.1.3'
these derivations will be built:
  /nix/store/2cc72xarm685nfx4xfr8ia4xb1vzxjn7-gmp-5.1.3.drv
  /nix/store/4pcfdwy2rmrghjf6wckg9mvja7qy3gv0-stdenv.drv
  /nix/store/5rzpvri6crlkx9xsiglvldbaxiky5cw4-gmp-5.1.3.drv
  /nix/store/8wgshzbp0859bg4506hsl3h0y2828bxx-cloog-0.18.0.drv
  /nix/store/bwjra6nw02myjr9hc64d97d25mhzr315-gnum4-1.4.17.drv
  /nix/store/glafkz8gy93hsjclkahkisr84ajskksj-ppl-1.0.drv
  /nix/store/kz6jgk6dv6r4fg34pghq7i726rdlbldi-gcc-wrapper-4.8.2.drv
  /nix/store/l051jz8rg3hnzn2yfk8n1lf6bqa22z4q-mpc-1.0.1.drv
  /nix/store/lrjgch5igs1yjxsli76ymf73a3qkwp74-coreutils-8.21.drv
  /nix/store/n4nr2nb9img1i85lld0qli7r1g4gmmp4-findutils-4.4.2.drv
  /nix/store/pl10z5zvacbq13a02v0zi5z68156gmyv-gcc-4.8.2.drv
  /nix/store/rigps8s2d95dc5z724pm4052vci3973i-isl-0.11.1.drv
  /nix/store/ryhdfzwj6x7p1l967ia7wvry3gh3yv2s-mpfr-3.1.2.drv
  /nix/store/ssvpaj92q2y7a1qmqx9nbvsixdk8pwad-diffutils-3.3.drv
building path(s) `/nix/store/xc98ianvgcyx73g325var6fcqbc3d9bf-gmp-5.1.3'
[pbuilding /nix/store/xc98ianvgcyx73g325var6fcqbc3d9bf-gmp-5.1.3
[punpacking sources
[3punpacking source archive /nix/store/9gsr07i24nxqgjh5qj1sabddvrfsvcfs-gmp-5.1.3.tar.bz2
[qsource root is gmp-5.1.3
[q[ppatching sources
[q[pconfiguring
configure flags: --disable-static --prefix=/nix/store/xc98ianvgcyx73g325var6fcqbc3d9bf-gmp-5.1.3 --enable-fat --enable-cxx CPPFLAGS=-fexceptions --with-pic 
checking build system type... coreisbr-apple-darwin13.2.0
checking host system type... coreisbr-apple-darwin13.2.0
checking for a BSD-compatible install... /usr/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... ./install-sh -c -d
checking for gawk... no
checking for mawk... no
checking for nawk... no
checking for awk... awk
checking whether make sets $(MAKE)... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking ABI=64
checking compiler gcc -O2 -pedantic -fomit-frame-pointer -m64 -fexceptions... no
checking ABI=x32
checking compiler gcc -O2 -pedantic -fomit-frame-pointer -mx32 -fexceptions... no
checking ABI=32
checking compiler gcc -m32 -O2 -pedantic -fomit-frame-pointer -fexceptions... no
checking compiler gcc -O2 -pedantic -fomit-frame-pointer -fexceptions... no
checking compiler icc -no-gcc -fexceptions... no
checking whether cc is gcc... yes
checking compiler cc -m32 -O2 -pedantic -fomit-frame-pointer -fexceptions... yes
checking compiler cc -m32 -O2 -pedantic -fomit-frame-pointer has sizeof(long)==4... yes
checking for gcc... cc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether cc accepts -g... yes
checking for cc option to accept ISO C89... none needed
checking for cc option to accept ISO C99... none needed
checking for cc option to accept ISO Standard C... (cached) none needed
checking how to run the C preprocessor... cc -E
checking build system compiler cc... yes
checking for build system preprocessor... cc -E
checking for build system executable suffix... 
checking whether build system compiler is ANSI... yes
checking for build system compiler math library... -lm
checking for g++... g++
checking whether we are using the GNU C++ compiler... yes
checking whether g++ accepts -g... yes
checking C++ compiler g++ -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer... yes
checking how to run the C++ preprocessor... g++ -E
checking for grep that handles long lines and -e... /usr/bin/grep
checking for egrep... /usr/bin/grep -E
checking if the assembler knows about MMX instructions... yes
checking if the assembler knows about SSE2 instructions... yes
using ABI="32"
      CC="cc"
      CFLAGS="-m32 -O2 -pedantic -fomit-frame-pointer"
      CPPFLAGS="-fexceptions"
      CXX="g++"
      CXXFLAGS="-m32 -O2 -pedantic -fomit-frame-pointer"
      MPN_PATH=" x86/fat x86 generic"
checking whether assembler supports --noexecstack option... no
checking for ar... ar
checking for BSD- or MS-compatible name lister (nm)... /usr/bin/nm
checking the name lister (/usr/bin/nm) interface... BSD nm
checking how to print strings... printf
checking for a sed that does not truncate output... /usr/bin/sed
checking for fgrep... /usr/bin/grep -F
checking for ld used by cc... /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld
checking if the linker (/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld) is GNU ld... no
checking whether ln -s works... yes
checking the maximum length of command line arguments... 196608
checking whether the shell understands some XSI constructs... yes
checking whether the shell understands "+="... yes
checking how to convert coreisbr-apple-darwin13.2.0 file names to coreisbr-apple-darwin13.2.0 format... func_convert_file_noop
checking how to convert coreisbr-apple-darwin13.2.0 file names to toolchain format... func_convert_file_noop
checking for /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... dlltool
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... no
checking for strip... strip
checking for ranlib... ranlib
checking command to parse /usr/bin/nm output from cc object... ok
checking for sysroot... no
checking for mt... no
checking if : is a manifest tool... no
checking for dsymutil... dsymutil
checking for nmedit... nmedit
checking for lipo... lipo
checking for otool... otool
checking for otool64... no
checking for -single_module linker flag... yes
checking for -exported_symbols_list linker flag... yes
checking for -force_load linker flag... yes
checking for ANSI C header files... yes
checking for sys/types.h... yes
checking for sys/stat.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for dlfcn.h... yes
checking for objdir... .libs
checking if cc supports -fno-rtti -fno-exceptions... yes
checking for cc option to produce PIC... -fno-common -DPIC
checking if cc PIC flag -fno-common -DPIC works... yes
checking if cc static flag -static works... no
checking if cc supports -c -o file.o... yes
checking if cc supports -c -o file.o... (cached) yes
checking whether the cc linker (/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin13.2.0 dyld
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking how to run the C++ preprocessor... g++ -E
checking for ld used by g++... /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld
checking if the linker (/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld) is GNU ld... no
checking whether the g++ linker (/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld) supports shared libraries... yes
checking for g++ option to produce PIC... -fno-common -DPIC
checking if g++ PIC flag -fno-common -DPIC works... yes
checking if g++ static flag -static works... no
checking if g++ supports -c -o file.o... yes
checking if g++ supports -c -o file.o... (cached) yes
checking whether the g++ linker (/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld) supports shared libraries... yes
checking dynamic linker characteristics... darwin13.2.0 dyld
checking how to hardcode library paths into programs... immediate
checking for ANSI C header files... (cached) yes
checking whether time.h and sys/time.h may both be included... yes
checking fcntl.h usability... yes
checking fcntl.h presence... yes
checking for fcntl.h... yes
checking float.h usability... yes
checking float.h presence... yes
checking for float.h... yes
checking invent.h usability... no
checking invent.h presence... no
checking for invent.h... no
checking langinfo.h usability... yes
checking langinfo.h presence... yes
checking for langinfo.h... yes
checking locale.h usability... yes
checking locale.h presence... yes
checking for locale.h... yes
checking nl_types.h usability... yes
checking nl_types.h presence... yes
checking for nl_types.h... yes
checking sys/attributes.h usability... no
checking sys/attributes.h presence... no
checking for sys/attributes.h... no
checking sys/iograph.h usability... no
checking sys/iograph.h presence... no
checking for sys/iograph.h... no
checking sys/mman.h usability... yes
checking sys/mman.h presence... yes
checking for sys/mman.h... yes
checking sys/param.h usability... yes
checking sys/param.h presence... yes
checking for sys/param.h... yes
checking sys/processor.h usability... no
checking sys/processor.h presence... no
checking for sys/processor.h... no
checking sys/pstat.h usability... no
checking sys/pstat.h presence... no
checking for sys/pstat.h... no
checking sys/sysinfo.h usability... no
checking sys/sysinfo.h presence... no
checking for sys/sysinfo.h... no
checking sys/syssgi.h usability... no
checking sys/syssgi.h presence... no
checking for sys/syssgi.h... no
checking sys/systemcfg.h usability... no
checking sys/systemcfg.h presence... no
checking for sys/systemcfg.h... no
checking sys/time.h usability... yes
checking sys/time.h presence... yes
checking for sys/time.h... yes
checking sys/times.h usability... yes
checking sys/times.h presence... yes
checking for sys/times.h... yes
checking for sys/resource.h... yes
checking for sys/sysctl.h... yes
checking for machine/hal_sysinfo.h... no
checking whether fgetc is declared... yes
checking whether fscanf is declared... yes
checking whether optarg is declared... yes
checking whether ungetc is declared... yes
checking whether vfprintf is declared... yes
checking whether sys_errlist is declared... yes
checking whether sys_nerr is declared... yes
checking return type of signal handlers... void
checking for intmax_t... yes
checking for long double... yes
checking for long long... yes
checking for ptrdiff_t... yes
checking for quad_t... yes
checking for uint_least32_t... yes
checking for intptr_t... yes
checking for preprocessor stringizing operator... yes
checking for working volatile... yes
checking for C/C++ restrict keyword... __restrict
checking whether <stdarg.h> exists and works... yes
checking whether gcc __attribute__ ((const)) works... yes
checking whether gcc __attribute__ ((malloc)) works... yes
checking whether gcc __attribute__ ((mode (XX))) works... yes
checking whether gcc __attribute__ ((noreturn)) works... yes
checking for inline... inline
checking for working alloca.h... yes
checking for alloca (via gmp-impl.h)... yes
checking how to allocate temporary memory... alloca
checking whether byte ordering is bigendian... no
checking format of `double' floating point... IEEE little endian
checking for alarm... yes
checking for attr_get... no
checking for clock... yes
checking for cputime... no
checking for getpagesize... yes
checking for getrusage... yes
checking for gettimeofday... yes
checking for getsysinfo... no
checking for localeconv... yes
checking for memset... yes
checking for mmap... yes
checking for mprotect... yes
checking for nl_langinfo... yes
checking for obstack_vprintf... no
checking for popen... yes
checking for processor_info... yes
checking for pstat_getprocessor... no
checking for raise... yes
checking for read_real_time... no
checking for sigaction... yes
checking for sigaltstack... yes
checking for sigstack... no
checking for syssgi... no
checking for strchr... yes
checking for strerror... yes
checking for strnlen... yes
checking for strtol... yes
checking for strtoul... yes
checking for sysconf... yes
checking for sysctl... yes
checking for sysctlbyname... yes
checking for times... yes
checking for library containing clock_gettime... no
checking for vsnprintf... yes
checking whether vsnprintf works... yes
checking whether sscanf needs writable input... no
checking for struct pst_processor.psp_iticksperclktick... no
checking sstream usability... yes
checking sstream presence... yes
checking for sstream... yes
checking for std::locale... yes
checking for suitable m4... m4
checking if m4wrap produces spurious output... no
checking how to switch to text section... .text
checking how to switch to data section... .data
checking for assembler label suffix... :
checking for assembler global directive... .globl
checking for assembler global directive attribute... 
checking if globals are prefixed by underscore... yes
checking how to switch to read-only data section...     .section    __TEXT,__const
checking for assembler .type directive... 
checking for assembler .size directive... 
checking for assembler local label prefix... L
checking for assembler byte directive... .byte
checking how to define a 32-bit word... .long
checking if .align assembly directive is logarithmic... yes
checking if the .align directive accepts an 0x90 fill in .text... yes
checking for assembler COFF type directives... no
checking if _GLOBAL_OFFSET_TABLE_ is prefixed by underscore... not applicable
checking if the assembler takes cl with shldl... yes
checking size of void *... 4
checking size of unsigned short... 2
checking size of unsigned... 4
checking size of unsigned long... 4
checking size of mp_limb_t... 4
checking for stack_t... yes
checking for tputs in -lncurses... yes
checking for readline in -lreadline... yes
checking readline/readline.h usability... yes
checking readline/readline.h presence... yes
checking for readline/readline.h... yes
checking readline/history.h usability... yes
checking readline/history.h presence... yes
checking for readline/history.h... yes
checking readline detected... yes
checking for bison... bison -y
checking for flex... flex
checking lex output file root... lex.yy
checking lex library... none needed
checking whether yytext is a pointer... no
checking for ranlib... (cached) ranlib
creating config.m4
configure: creating ./config.status
config.status: creating demos/pexpr-config.h
config.status: creating demos/calc/calc-config.h
config.status: creating Makefile
config.status: creating mpf/Makefile
config.status: creating mpn/Makefile
config.status: creating mpq/Makefile
config.status: creating mpz/Makefile
config.status: creating printf/Makefile
config.status: creating scanf/Makefile
config.status: creating rand/Makefile
config.status: creating cxx/Makefile
config.status: creating tests/Makefile
config.status: creating tests/devel/Makefile
config.status: creating tests/mpf/Makefile
config.status: creating tests/mpn/Makefile
config.status: creating tests/mpq/Makefile
config.status: creating tests/mpz/Makefile
config.status: creating tests/rand/Makefile
config.status: creating tests/misc/Makefile
config.status: creating tests/cxx/Makefile
config.status: creating doc/Makefile
config.status: creating tune/Makefile
config.status: creating demos/Makefile
config.status: creating demos/calc/Makefile
config.status: creating demos/expr/Makefile
config.status: creating gmp.h
config.status: creating config.h
config.status: linking mpn/x86/fat/fat.c to mpn/fat.c
config.status: linking mpn/x86/fat/fat_entry.asm to mpn/fat_entry.asm
config.status: linking mpn/generic/add.c to mpn/add.c
config.status: linking mpn/generic/add_1.c to mpn/add_1.c
config.status: linking mpn/generic/sub.c to mpn/sub.c
config.status: linking mpn/generic/sub_1.c to mpn/sub_1.c
config.status: linking mpn/generic/addcnd_n.c to mpn/addcnd_n.c
config.status: linking mpn/generic/subcnd_n.c to mpn/subcnd_n.c
config.status: linking mpn/generic/neg.c to mpn/neg.c
config.status: linking mpn/generic/add_err1_n.c to mpn/add_err1_n.c
config.status: linking mpn/generic/add_err2_n.c to mpn/add_err2_n.c
config.status: linking mpn/generic/add_err3_n.c to mpn/add_err3_n.c
config.status: linking mpn/generic/sub_err1_n.c to mpn/sub_err1_n.c
config.status: linking mpn/generic/sub_err2_n.c to mpn/sub_err2_n.c
config.status: linking mpn/generic/sub_err3_n.c to mpn/sub_err3_n.c
config.status: linking mpn/generic/diveby3.c to mpn/diveby3.c
config.status: linking mpn/generic/divis.c to mpn/divis.c
config.status: linking mpn/generic/divrem.c to mpn/divrem.c
config.status: linking mpn/x86/divrem_2.asm to mpn/divrem_2.asm
config.status: linking mpn/generic/fib2_ui.c to mpn/fib2_ui.c
config.status: linking mpn/generic/dump.c to mpn/dump.c
config.status: linking mpn/generic/mod_1_3.c to mpn/mod_1_3.c
config.status: linking mpn/generic/mul.c to mpn/mul.c
config.status: linking mpn/generic/mul_fft.c to mpn/mul_fft.c
config.status: linking mpn/generic/mul_n.c to mpn/mul_n.c
config.status: linking mpn/generic/sqr.c to mpn/sqr.c
config.status: linking mpn/generic/nussbaumer_mul.c to mpn/nussbaumer_mul.c
config.status: linking mpn/generic/mulmid_basecase.c to mpn/mulmid_basecase.c
config.status: linking mpn/generic/toom42_mulmid.c to mpn/toom42_mulmid.c
config.status: linking mpn/generic/mulmid_n.c to mpn/mulmid_n.c
config.status: linking mpn/generic/mulmid.c to mpn/mulmid.c
config.status: linking mpn/generic/random.c to mpn/random.c
config.status: linking mpn/generic/random2.c to mpn/random2.c
config.status: linking mpn/generic/pow_1.c to mpn/pow_1.c
config.status: linking mpn/generic/rootrem.c to mpn/rootrem.c
config.status: linking mpn/generic/sqrtrem.c to mpn/sqrtrem.c
config.status: linking mpn/generic/get_str.c to mpn/get_str.c
config.status: linking mpn/generic/set_str.c to mpn/set_str.c
config.status: linking mpn/generic/scan0.c to mpn/scan0.c
config.status: linking mpn/generic/scan1.c to mpn/scan1.c
config.status: linking mpn/generic/popham.c to mpn/popcount.c
config.status: linking mpn/generic/popham.c to mpn/hamdist.c
config.status: linking mpn/generic/cmp.c to mpn/cmp.c
config.status: linking mpn/generic/perfsqr.c to mpn/perfsqr.c
config.status: linking mpn/generic/perfpow.c to mpn/perfpow.c
config.status: linking mpn/generic/gcd.c to mpn/gcd.c
config.status: linking mpn/generic/gcdext_1.c to mpn/gcdext_1.c
config.status: linking mpn/generic/gcdext.c to mpn/gcdext.c
config.status: linking mpn/generic/gcd_subdiv_step.c to mpn/gcd_subdiv_step.c
config.status: linking mpn/generic/gcdext_lehmer.c to mpn/gcdext_lehmer.c
config.status: linking mpn/generic/div_q.c to mpn/div_q.c
config.status: linking mpn/generic/tdiv_qr.c to mpn/tdiv_qr.c
config.status: linking mpn/generic/jacbase.c to mpn/jacbase.c
config.status: linking mpn/generic/jacobi_2.c to mpn/jacobi_2.c
config.status: linking mpn/generic/jacobi.c to mpn/jacobi.c
config.status: linking mpn/generic/get_d.c to mpn/get_d.c
config.status: linking mpn/generic/matrix22_mul.c to mpn/matrix22_mul.c
config.status: linking mpn/generic/matrix22_mul1_inverse_vector.c to mpn/matrix22_mul1_inverse_vector.c
config.status: linking mpn/generic/hgcd_matrix.c to mpn/hgcd_matrix.c
config.status: linking mpn/generic/hgcd2.c to mpn/hgcd2.c
config.status: linking mpn/generic/hgcd_step.c to mpn/hgcd_step.c
config.status: linking mpn/generic/hgcd_reduce.c to mpn/hgcd_reduce.c
config.status: linking mpn/generic/hgcd.c to mpn/hgcd.c
config.status: linking mpn/generic/hgcd_appr.c to mpn/hgcd_appr.c
config.status: linking mpn/generic/hgcd2_jacobi.c to mpn/hgcd2_jacobi.c
config.status: linking mpn/generic/hgcd_jacobi.c to mpn/hgcd_jacobi.c
config.status: linking mpn/generic/mullo_n.c to mpn/mullo_n.c
config.status: linking mpn/generic/toom22_mul.c to mpn/toom22_mul.c
config.status: linking mpn/generic/toom32_mul.c to mpn/toom32_mul.c
config.status: linking mpn/generic/toom42_mul.c to mpn/toom42_mul.c
config.status: linking mpn/generic/toom52_mul.c to mpn/toom52_mul.c
config.status: linking mpn/generic/toom62_mul.c to mpn/toom62_mul.c
config.status: linking mpn/generic/toom33_mul.c to mpn/toom33_mul.c
config.status: linking mpn/generic/toom43_mul.c to mpn/toom43_mul.c
config.status: linking mpn/generic/toom53_mul.c to mpn/toom53_mul.c
config.status: linking mpn/generic/toom54_mul.c to mpn/toom54_mul.c
config.status: linking mpn/generic/toom63_mul.c to mpn/toom63_mul.c
config.status: linking mpn/generic/toom44_mul.c to mpn/toom44_mul.c
config.status: linking mpn/generic/toom6h_mul.c to mpn/toom6h_mul.c
config.status: linking mpn/generic/toom6_sqr.c to mpn/toom6_sqr.c
config.status: linking mpn/generic/toom8h_mul.c to mpn/toom8h_mul.c
config.status: linking mpn/generic/toom8_sqr.c to mpn/toom8_sqr.c
config.status: linking mpn/generic/toom_couple_handling.c to mpn/toom_couple_handling.c
config.status: linking mpn/generic/toom2_sqr.c to mpn/toom2_sqr.c
config.status: linking mpn/generic/toom3_sqr.c to mpn/toom3_sqr.c
config.status: linking mpn/generic/toom4_sqr.c to mpn/toom4_sqr.c
config.status: linking mpn/generic/toom_eval_dgr3_pm1.c to mpn/toom_eval_dgr3_pm1.c
config.status: linking mpn/generic/toom_eval_dgr3_pm2.c to mpn/toom_eval_dgr3_pm2.c
config.status: linking mpn/generic/toom_eval_pm1.c to mpn/toom_eval_pm1.c
config.status: linking mpn/generic/toom_eval_pm2.c to mpn/toom_eval_pm2.c
config.status: linking mpn/generic/toom_eval_pm2exp.c to mpn/toom_eval_pm2exp.c
config.status: linking mpn/generic/toom_eval_pm2rexp.c to mpn/toom_eval_pm2rexp.c
config.status: linking mpn/generic/toom_interpolate_5pts.c to mpn/toom_interpolate_5pts.c
config.status: linking mpn/generic/toom_interpolate_6pts.c to mpn/toom_interpolate_6pts.c
config.status: linking mpn/generic/toom_interpolate_7pts.c to mpn/toom_interpolate_7pts.c
config.status: linking mpn/generic/toom_interpolate_8pts.c to mpn/toom_interpolate_8pts.c
config.status: linking mpn/generic/toom_interpolate_12pts.c to mpn/toom_interpolate_12pts.c
config.status: linking mpn/generic/toom_interpolate_16pts.c to mpn/toom_interpolate_16pts.c
config.status: linking mpn/generic/invertappr.c to mpn/invertappr.c
config.status: linking mpn/generic/invert.c to mpn/invert.c
config.status: linking mpn/generic/binvert.c to mpn/binvert.c
config.status: linking mpn/generic/mulmod_bnm1.c to mpn/mulmod_bnm1.c
config.status: linking mpn/generic/sqrmod_bnm1.c to mpn/sqrmod_bnm1.c
config.status: linking mpn/generic/div_qr_2.c to mpn/div_qr_2.c
config.status: linking mpn/generic/div_qr_2n_pi1.c to mpn/div_qr_2n_pi1.c
config.status: linking mpn/generic/div_qr_2u_pi1.c to mpn/div_qr_2u_pi1.c
config.status: linking mpn/generic/sbpi1_div_q.c to mpn/sbpi1_div_q.c
config.status: linking mpn/generic/sbpi1_div_qr.c to mpn/sbpi1_div_qr.c
config.status: linking mpn/generic/sbpi1_divappr_q.c to mpn/sbpi1_divappr_q.c
config.status: linking mpn/generic/dcpi1_div_q.c to mpn/dcpi1_div_q.c
config.status: linking mpn/generic/dcpi1_div_qr.c to mpn/dcpi1_div_qr.c
config.status: linking mpn/generic/dcpi1_divappr_q.c to mpn/dcpi1_divappr_q.c
config.status: linking mpn/generic/mu_div_qr.c to mpn/mu_div_qr.c
config.status: linking mpn/generic/mu_divappr_q.c to mpn/mu_divappr_q.c
config.status: linking mpn/generic/mu_div_q.c to mpn/mu_div_q.c
config.status: linking mpn/x86/bdiv_q_1.asm to mpn/bdiv_q_1.asm
config.status: linking mpn/generic/sbpi1_bdiv_q.c to mpn/sbpi1_bdiv_q.c
config.status: linking mpn/generic/sbpi1_bdiv_qr.c to mpn/sbpi1_bdiv_qr.c
config.status: linking mpn/generic/dcpi1_bdiv_q.c to mpn/dcpi1_bdiv_q.c
config.status: linking mpn/generic/dcpi1_bdiv_qr.c to mpn/dcpi1_bdiv_qr.c
config.status: linking mpn/generic/mu_bdiv_q.c to mpn/mu_bdiv_q.c
config.status: linking mpn/generic/mu_bdiv_qr.c to mpn/mu_bdiv_qr.c
config.status: linking mpn/generic/bdiv_q.c to mpn/bdiv_q.c
config.status: linking mpn/generic/bdiv_qr.c to mpn/bdiv_qr.c
config.status: linking mpn/generic/broot.c to mpn/broot.c
config.status: linking mpn/generic/brootinv.c to mpn/brootinv.c
config.status: linking mpn/generic/bsqrt.c to mpn/bsqrt.c
config.status: linking mpn/generic/bsqrtinv.c to mpn/bsqrtinv.c
config.status: linking mpn/generic/divexact.c to mpn/divexact.c
config.status: linking mpn/generic/redc_n.c to mpn/redc_n.c
config.status: linking mpn/generic/powm.c to mpn/powm.c
config.status: linking mpn/generic/powlo.c to mpn/powlo.c
config.status: linking mpn/generic/powm_sec.c to mpn/powm_sec.c
config.status: linking mpn/generic/sb_div_sec.c to mpn/sb_div_qr_sec.c
config.status: linking mpn/generic/sb_div_sec.c to mpn/sb_div_r_sec.c
config.status: linking mpn/generic/sbpi1_div_sec.c to mpn/sbpi1_div_qr_sec.c
config.status: linking mpn/generic/sbpi1_div_sec.c to mpn/sbpi1_div_r_sec.c
config.status: linking mpn/generic/trialdiv.c to mpn/trialdiv.c
config.status: linking mpn/generic/remove.c to mpn/remove.c
config.status: linking mpn/generic/logops_n.c to mpn/and_n.c
config.status: linking mpn/generic/logops_n.c to mpn/andn_n.c
config.status: linking mpn/generic/logops_n.c to mpn/nand_n.c
config.status: linking mpn/generic/logops_n.c to mpn/ior_n.c
config.status: linking mpn/generic/logops_n.c to mpn/iorn_n.c
config.status: linking mpn/generic/logops_n.c to mpn/nior_n.c
config.status: linking mpn/generic/logops_n.c to mpn/xor_n.c
config.status: linking mpn/generic/logops_n.c to mpn/xnor_n.c
config.status: linking mpn/generic/zero.c to mpn/zero.c
config.status: linking mpn/x86/tabselect.asm to mpn/tabselect.asm
config.status: linking mpn/generic/comb_tables.c to mpn/comb_tables.c
config.status: linking mpn/x86/umul.asm to mpn/umul.asm
config.status: linking mpn/x86/udiv.asm to mpn/udiv.asm
config.status: linking mpn/generic/add_n_sub_n.c to mpn/add_n_sub_n.c
config.status: linking mpn/x86/fat/gmp-mparam.h to gmp-mparam.h
config.status: executing libtool commands
configure: summary of build options:

  Version:           GNU MP 5.1.3
  Host type:         coreisbr-apple-darwin13.2.0
  ABI:               32
  Install prefix:    /nix/store/xc98ianvgcyx73g325var6fcqbc3d9bf-gmp-5.1.3
  Compiler:          cc
  Static libraries:  no
  Shared libraries:  yes

[q[pbuilding
make flags: SHELL=/bin/bash    
cc `test -f 'gen-fac.c' || echo './'`gen-fac.c -o gen-fac
./gen-fac 32 0 >fac_table.h || (rm -f fac_table.h; exit 1)
cc `test -f 'gen-fib.c' || echo './'`gen-fib.c -o gen-fib
./gen-fib header 32 0 >fib_table.h || (rm -f fib_table.h; exit 1)
./gen-fib table 32 0 >mpn/fib_table.c || (rm -f mpn/fib_table.c; exit 1)
cc `test -f 'gen-bases.c' || echo './'`gen-bases.c -o gen-bases -lm
./gen-bases header 32 0 >mp_bases.h || (rm -f mp_bases.h; exit 1)
./gen-bases table 32 0 >mpn/mp_bases.c || (rm -f mpn/mp_bases.c; exit 1)
cc `test -f 'gen-trialdivtab.c' || echo './'`gen-trialdivtab.c -o gen-trialdivtab -lm
./gen-trialdivtab 32 8000 >trialdivtab.h || (rm -f trialdivtab.h; exit 1)
cc `test -f 'gen-jacobitab.c' || echo './'`gen-jacobitab.c -o gen-jacobitab
./gen-jacobitab >mpn/jacobitab.h || (rm -f mpn/jacobitab.h; exit 1)
cc `test -f 'gen-psqr.c' || echo './'`gen-psqr.c -o gen-psqr -lm
./gen-psqr 32 0 >mpn/perfsqr.h || (rm -f mpn/perfsqr.h; exit 1)
/Applications/Xcode.app/Contents/Developer/usr/bin/make  all-recursive
Making all in tests
Making all in .
make[3]: Nothing to be done for `all-am'.
Making all in devel
make[3]: Nothing to be done for `all'.
Making all in mpn
make[3]: Nothing to be done for `all'.
Making all in mpz
make[3]: Nothing to be done for `all'.
Making all in mpq
make[3]: Nothing to be done for `all'.
Making all in mpf
make[3]: Nothing to be done for `all'.
Making all in rand
make[3]: Nothing to be done for `all'.
Making all in misc
make[3]: Nothing to be done for `all'.
Making all in cxx
make[3]: Nothing to be done for `all'.
Making all in mpn
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fib_table | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fib_table.lo fib_table.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fib_table -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fib_table.c  -fno-common -DPIC -o .libs/fib_table.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo mp_bases | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o mp_bases.lo mp_bases.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_mp_bases -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c mp_bases.c  -fno-common -DPIC -o .libs/mp_bases.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_add_n | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_add_n.asm' || echo './'`x86_add_n.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_add_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_add_n.asm  -fno-common -DPIC -o .libs/x86_add_n.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_add_n -DPIC x86_add_n.asm >tmp-x86_add_n.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_add_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_add_n.s -fno-common -DPIC -o .libs/x86_add_n.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_addmul_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_addmul_1.asm' || echo './'`x86_addmul_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_addmul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_addmul_1.asm  -fno-common -DPIC -o .libs/x86_addmul_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_addmul_1 -DPIC x86_addmul_1.asm >tmp-x86_addmul_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_addmul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_addmul_1.s -fno-common -DPIC -o .libs/x86_addmul_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_bdiv_dbm1c | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_bdiv_dbm1c.asm' || echo './'`x86_bdiv_dbm1c.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_bdiv_dbm1c -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_bdiv_dbm1c.asm  -fno-common -DPIC -o .libs/x86_bdiv_dbm1c.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_bdiv_dbm1c -DPIC x86_bdiv_dbm1c.asm >tmp-x86_bdiv_dbm1c.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_bdiv_dbm1c -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_bdiv_dbm1c.s -fno-common -DPIC -o .libs/x86_bdiv_dbm1c.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_copyd | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_copyd.asm' || echo './'`x86_copyd.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_copyd -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_copyd.asm  -fno-common -DPIC -o .libs/x86_copyd.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_copyd -DPIC x86_copyd.asm >tmp-x86_copyd.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_copyd -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_copyd.s -fno-common -DPIC -o .libs/x86_copyd.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_copyi | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_copyi.asm' || echo './'`x86_copyi.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_copyi -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_copyi.asm  -fno-common -DPIC -o .libs/x86_copyi.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_copyi -DPIC x86_copyi.asm >tmp-x86_copyi.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_copyi -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_copyi.s -fno-common -DPIC -o .libs/x86_copyi.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_dive_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_dive_1.asm' || echo './'`x86_dive_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_dive_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_dive_1.asm  -fno-common -DPIC -o .libs/x86_dive_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_dive_1 -DPIC x86_dive_1.asm >tmp-x86_dive_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_dive_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_dive_1.s -fno-common -DPIC -o .libs/x86_dive_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_divrem_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_divrem_1.asm' || echo './'`x86_divrem_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_divrem_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_divrem_1.asm  -fno-common -DPIC -o .libs/x86_divrem_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_divrem_1 -DPIC x86_divrem_1.asm >tmp-x86_divrem_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_divrem_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_divrem_1.s -fno-common -DPIC -o .libs/x86_divrem_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_lshift | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_lshift.asm' || echo './'`x86_lshift.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_lshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_lshift.asm  -fno-common -DPIC -o .libs/x86_lshift.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_lshift -DPIC x86_lshift.asm >tmp-x86_lshift.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_lshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_lshift.s -fno-common -DPIC -o .libs/x86_lshift.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_mod_34lsub1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_mod_34lsub1.asm' || echo './'`x86_mod_34lsub1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_mod_34lsub1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_mod_34lsub1.asm  -fno-common -DPIC -o .libs/x86_mod_34lsub1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_mod_34lsub1 -DPIC x86_mod_34lsub1.asm >tmp-x86_mod_34lsub1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_mod_34lsub1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_mod_34lsub1.s -fno-common -DPIC -o .libs/x86_mod_34lsub1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_mul_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_mul_1.asm' || echo './'`x86_mul_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_mul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_mul_1.asm  -fno-common -DPIC -o .libs/x86_mul_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_mul_1 -DPIC x86_mul_1.asm >tmp-x86_mul_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_mul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_mul_1.s -fno-common -DPIC -o .libs/x86_mul_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_mul_basecase | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_mul_basecase.asm' || echo './'`x86_mul_basecase.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_mul_basecase -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_mul_basecase.asm  -fno-common -DPIC -o .libs/x86_mul_basecase.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_mul_basecase -DPIC x86_mul_basecase.asm >tmp-x86_mul_basecase.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_mul_basecase -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_mul_basecase.s -fno-common -DPIC -o .libs/x86_mul_basecase.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_rshift | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_rshift.asm' || echo './'`x86_rshift.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_rshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_rshift.asm  -fno-common -DPIC -o .libs/x86_rshift.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_rshift -DPIC x86_rshift.asm >tmp-x86_rshift.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_rshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_rshift.s -fno-common -DPIC -o .libs/x86_rshift.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_sqr_basecase | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_sqr_basecase.asm' || echo './'`x86_sqr_basecase.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_sqr_basecase -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_sqr_basecase.asm  -fno-common -DPIC -o .libs/x86_sqr_basecase.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_sqr_basecase -DPIC x86_sqr_basecase.asm >tmp-x86_sqr_basecase.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_sqr_basecase -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_sqr_basecase.s -fno-common -DPIC -o .libs/x86_sqr_basecase.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_sub_n | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_sub_n.asm' || echo './'`x86_sub_n.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_sub_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_sub_n.asm  -fno-common -DPIC -o .libs/x86_sub_n.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_sub_n -DPIC x86_sub_n.asm >tmp-x86_sub_n.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_sub_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_sub_n.s -fno-common -DPIC -o .libs/x86_sub_n.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo x86_submul_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'x86_submul_1.asm' || echo './'`x86_submul_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_submul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer x86_submul_1.asm  -fno-common -DPIC -o .libs/x86_submul_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_x86_submul_1 -DPIC x86_submul_1.asm >tmp-x86_submul_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_x86_submul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-x86_submul_1.s -fno-common -DPIC -o .libs/x86_submul_1.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_com | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_com.lo fat_com.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_com -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_com.c  -fno-common -DPIC -o .libs/fat_com.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_gcd_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_gcd_1.lo fat_gcd_1.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_gcd_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_gcd_1.c  -fno-common -DPIC -o .libs/fat_gcd_1.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_lshiftc | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_lshiftc.lo fat_lshiftc.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_lshiftc -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_lshiftc.c  -fno-common -DPIC -o .libs/fat_lshiftc.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_mod_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_mod_1.lo fat_mod_1.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_mod_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_mod_1.c  -fno-common -DPIC -o .libs/fat_mod_1.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_mod_1_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_mod_1_1.lo fat_mod_1_1.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_mod_1_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_mod_1_1.c  -fno-common -DPIC -o .libs/fat_mod_1_1.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_mod_1_2 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_mod_1_2.lo fat_mod_1_2.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_mod_1_2 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_mod_1_2.c  -fno-common -DPIC -o .libs/fat_mod_1_2.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_mod_1_4 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_mod_1_4.lo fat_mod_1_4.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_mod_1_4 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_mod_1_4.c  -fno-common -DPIC -o .libs/fat_mod_1_4.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_mode1o | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_mode1o.lo fat_mode1o.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_mode1o -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_mode1o.c  -fno-common -DPIC -o .libs/fat_mode1o.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_mullo_basecase | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_mullo_basecase.lo fat_mullo_basecase.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_mullo_basecase -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_mullo_basecase.c  -fno-common -DPIC -o .libs/fat_mullo_basecase.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_redc_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_redc_1.lo fat_redc_1.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_redc_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_redc_1.c  -fno-common -DPIC -o .libs/fat_redc_1.o
/bin/bash ../libtool --tag=CC   --mode=compile cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo fat_redc_2 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer -c -o fat_redc_2.lo fat_redc_2.c
libtool: compile:  cc -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_fat_redc_2 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer -c fat_redc_2.c  -fno-common -DPIC -o .libs/fat_redc_2.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_add_n | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_add_n.asm' || echo './'`k6_add_n.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_add_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_add_n.asm  -fno-common -DPIC -o .libs/k6_add_n.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_add_n -DPIC k6_add_n.asm >tmp-k6_add_n.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_add_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_add_n.s -fno-common -DPIC -o .libs/k6_add_n.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_addmul_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_addmul_1.asm' || echo './'`k6_addmul_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_addmul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_addmul_1.asm  -fno-common -DPIC -o .libs/k6_addmul_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_addmul_1 -DPIC k6_addmul_1.asm >tmp-k6_addmul_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_addmul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_addmul_1.s -fno-common -DPIC -o .libs/k6_addmul_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_divrem_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_divrem_1.asm' || echo './'`k6_divrem_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_divrem_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_divrem_1.asm  -fno-common -DPIC -o .libs/k6_divrem_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_divrem_1 -DPIC k6_divrem_1.asm >tmp-k6_divrem_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_divrem_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_divrem_1.s -fno-common -DPIC -o .libs/k6_divrem_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_gcd_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_gcd_1.asm' || echo './'`k6_gcd_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_gcd_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_gcd_1.asm  -fno-common -DPIC -o .libs/k6_gcd_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_gcd_1 -DPIC k6_gcd_1.asm >tmp-k6_gcd_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_gcd_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_gcd_1.s -fno-common -DPIC -o .libs/k6_gcd_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_mod_34lsub1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_mod_34lsub1.asm' || echo './'`k6_mod_34lsub1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_mod_34lsub1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_mod_34lsub1.asm  -fno-common -DPIC -o .libs/k6_mod_34lsub1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_mod_34lsub1 -DPIC k6_mod_34lsub1.asm >tmp-k6_mod_34lsub1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_mod_34lsub1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_mod_34lsub1.s -fno-common -DPIC -o .libs/k6_mod_34lsub1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_mode1o | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_mode1o.asm' || echo './'`k6_mode1o.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_mode1o -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_mode1o.asm  -fno-common -DPIC -o .libs/k6_mode1o.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_mode1o -DPIC k6_mode1o.asm >tmp-k6_mode1o.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_mode1o -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_mode1o.s -fno-common -DPIC -o .libs/k6_mode1o.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_mul_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_mul_1.asm' || echo './'`k6_mul_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_mul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_mul_1.asm  -fno-common -DPIC -o .libs/k6_mul_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_mul_1 -DPIC k6_mul_1.asm >tmp-k6_mul_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_mul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_mul_1.s -fno-common -DPIC -o .libs/k6_mul_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_mul_basecase | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_mul_basecase.asm' || echo './'`k6_mul_basecase.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_mul_basecase -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_mul_basecase.asm  -fno-common -DPIC -o .libs/k6_mul_basecase.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_mul_basecase -DPIC k6_mul_basecase.asm >tmp-k6_mul_basecase.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_mul_basecase -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_mul_basecase.s -fno-common -DPIC -o .libs/k6_mul_basecase.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_pre_mod_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_pre_mod_1.asm' || echo './'`k6_pre_mod_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_pre_mod_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_pre_mod_1.asm  -fno-common -DPIC -o .libs/k6_pre_mod_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_pre_mod_1 -DPIC k6_pre_mod_1.asm >tmp-k6_pre_mod_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_pre_mod_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_pre_mod_1.s -fno-common -DPIC -o .libs/k6_pre_mod_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_sqr_basecase | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_sqr_basecase.asm' || echo './'`k6_sqr_basecase.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_sqr_basecase -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_sqr_basecase.asm  -fno-common -DPIC -o .libs/k6_sqr_basecase.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_sqr_basecase -DPIC k6_sqr_basecase.asm >tmp-k6_sqr_basecase.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_sqr_basecase -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_sqr_basecase.s -fno-common -DPIC -o .libs/k6_sqr_basecase.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_sub_n | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_sub_n.asm' || echo './'`k6_sub_n.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_sub_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_sub_n.asm  -fno-common -DPIC -o .libs/k6_sub_n.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_sub_n -DPIC k6_sub_n.asm >tmp-k6_sub_n.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_sub_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_sub_n.s -fno-common -DPIC -o .libs/k6_sub_n.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6_submul_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6_submul_1.asm' || echo './'`k6_submul_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_submul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6_submul_1.asm  -fno-common -DPIC -o .libs/k6_submul_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6_submul_1 -DPIC k6_submul_1.asm >tmp-k6_submul_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6_submul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6_submul_1.s -fno-common -DPIC -o .libs/k6_submul_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6m_com | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6m_com.asm' || echo './'`k6m_com.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6m_com -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6m_com.asm  -fno-common -DPIC -o .libs/k6m_com.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6m_com -DPIC k6m_com.asm >tmp-k6m_com.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6m_com -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6m_com.s -fno-common -DPIC -o .libs/k6m_com.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6m_dive_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6m_dive_1.asm' || echo './'`k6m_dive_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6m_dive_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6m_dive_1.asm  -fno-common -DPIC -o .libs/k6m_dive_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6m_dive_1 -DPIC k6m_dive_1.asm >tmp-k6m_dive_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6m_dive_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6m_dive_1.s -fno-common -DPIC -o .libs/k6m_dive_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6m_lshift | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6m_lshift.asm' || echo './'`k6m_lshift.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6m_lshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6m_lshift.asm  -fno-common -DPIC -o .libs/k6m_lshift.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6m_lshift -DPIC k6m_lshift.asm >tmp-k6m_lshift.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6m_lshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6m_lshift.s -fno-common -DPIC -o .libs/k6m_lshift.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k6m_rshift | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k6m_rshift.asm' || echo './'`k6m_rshift.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6m_rshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k6m_rshift.asm  -fno-common -DPIC -o .libs/k6m_rshift.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k6m_rshift -DPIC k6m_rshift.asm >tmp-k6m_rshift.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k6m_rshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k6m_rshift.s -fno-common -DPIC -o .libs/k6m_rshift.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k62_copyd | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k62_copyd.asm' || echo './'`k62_copyd.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k62_copyd -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k62_copyd.asm  -fno-common -DPIC -o .libs/k62_copyd.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k62_copyd -DPIC k62_copyd.asm >tmp-k62_copyd.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k62_copyd -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k62_copyd.s -fno-common -DPIC -o .libs/k62_copyd.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k62_lshift | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k62_lshift.asm' || echo './'`k62_lshift.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k62_lshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k62_lshift.asm  -fno-common -DPIC -o .libs/k62_lshift.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k62_lshift -DPIC k62_lshift.asm >tmp-k62_lshift.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k62_lshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k62_lshift.s -fno-common -DPIC -o .libs/k62_lshift.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k62_rshift | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k62_rshift.asm' || echo './'`k62_rshift.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k62_rshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k62_rshift.asm  -fno-common -DPIC -o .libs/k62_rshift.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k62_rshift -DPIC k62_rshift.asm >tmp-k62_rshift.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k62_rshift -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k62_rshift.s -fno-common -DPIC -o .libs/k62_rshift.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k7_add_n | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k7_add_n.asm' || echo './'`k7_add_n.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_add_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k7_add_n.asm  -fno-common -DPIC -o .libs/k7_add_n.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k7_add_n -DPIC k7_add_n.asm >tmp-k7_add_n.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_add_n -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k7_add_n.s -fno-common -DPIC -o .libs/k7_add_n.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k7_addmul_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k7_addmul_1.asm' || echo './'`k7_addmul_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_addmul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k7_addmul_1.asm  -fno-common -DPIC -o .libs/k7_addmul_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k7_addmul_1 -DPIC k7_addmul_1.asm >tmp-k7_addmul_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_addmul_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k7_addmul_1.s -fno-common -DPIC -o .libs/k7_addmul_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k7_dive_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k7_dive_1.asm' || echo './'`k7_dive_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_dive_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k7_dive_1.asm  -fno-common -DPIC -o .libs/k7_dive_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k7_dive_1 -DPIC k7_dive_1.asm >tmp-k7_dive_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_dive_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k7_dive_1.s -fno-common -DPIC -o .libs/k7_dive_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k7_gcd_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k7_gcd_1.asm' || echo './'`k7_gcd_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_gcd_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k7_gcd_1.asm  -fno-common -DPIC -o .libs/k7_gcd_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k7_gcd_1 -DPIC k7_gcd_1.asm >tmp-k7_gcd_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_gcd_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k7_gcd_1.s -fno-common -DPIC -o .libs/k7_gcd_1.o
/bin/bash ../libtool --mode=compile --tag=CC ../mpn/m4-ccas --m4="m4" cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_`echo k7_mod_1_1 | sed 's/_$//'`  -fexceptions  -m32 -O2 -pedantic -fomit-frame-pointer  `test -f 'k7_mod_1_1.asm' || echo './'`k7_mod_1_1.asm
libtool: compile:  ../mpn/m4-ccas --m4=m4 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_mod_1_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer k7_mod_1_1.asm  -fno-common -DPIC -o .libs/k7_mod_1_1.o
m4  -DHAVE_CONFIG_H -D__GMP_WITHIN_GMP -DOPERATION_k7_mod_1_1 -DPIC k7_mod_1_1.asm >tmp-k7_mod_1_1.s
 cc -c -DHAVE_CONFIG_H -I. -I.. -D__GMP_WITHIN_GMP -I.. -DOPERATION_k7_mod_1_1 -fexceptions -m32 -O2 -pedantic -fomit-frame-pointer tmp-k7_mod_1_1.s -fno-common -DPIC -o .libs/k7_mod_1_1.o
tmp-k7_mod_1_1.s:140:2: error: ambiguous instructions require an explicit suffix (could be 'subb', 'subw', 'subl', or 'subq')
 sub $3, 28(%esp)
 ^
make[2]: *** [k7_mod_1_1.lo] Error 1
make[1]: *** [all-recursive] Error 1
make: *** [all] Error 2
[q[qbuilder for `/nix/store/2cc72xarm685nfx4xfr8ia4xb1vzxjn7-gmp-5.1.3.drv' failed with exit code 2
cannot build derivation `/nix/store/lrjgch5igs1yjxsli76ymf73a3qkwp74-coreutils-8.21.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/4pcfdwy2rmrghjf6wckg9mvja7qy3gv0-stdenv.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/5rzpvri6crlkx9xsiglvldbaxiky5cw4-gmp-5.1.3.drv': 1 dependencies couldn't be built
error: build of `/nix/store/5rzpvri6crlkx9xsiglvldbaxiky5cw4-gmp-5.1.3.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2651

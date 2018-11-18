From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyrus-sasl doesnt cross compile
Date: Sun, 18 Nov 2018 18:38:22 +0000
Message-ID: <50539.c439715017@nixpkgs.nixlore.dev>
In-Reply-To: <50539@nixpkgs.nixlore.dev>
References: <50539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50539#issuecomment-439715017
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @dtzWill,

Addding ``` depsBuildBuild = [ buildPackages.stdenv.cc ]; ``` leads to the following:

Any ideas?
```
[void@fermat:~/pi]$ nix-build -I nixpkgs=~/nixpkgs -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = t1.lib.systems.examples.raspberryPi // { system = "armv6l-linux"; }; }; in pkgs.cyrus_sasl'
these derivations will be built:
  /nix/store/3dryxjp3jcc8m0xr15xkcqq9m0f2yq6y-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf.drv
building '/nix/store/3dryxjp3jcc8m0xr15xkcqq9m0f2yq6y-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/3xfzqpybl544nfrahq1xzp77nd1hfk5p-cyrus-sasl-2.1.27.tar.gz
source root is cyrus-sasl-2.1.27
setting SOURCE_DATE_EPOCH to timestamp 1541700275 of file cyrus-sasl-2.1.27/man/sasl_verifyfile_t.3
patching sources
applying patch /nix/store/s88ghhri7aq8g4r2p955n71zsiwfmm8h-missing-size_t.patch
patching file include/sasl.h
Hunk #1 succeeded at 123 with fuzz 2 (offset 2 lines).
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
configuring
fixing libtool script ./config/ltmain.sh
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/1a8pgrw0lkqj0ssdz6d75wnkql4b34yf-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf --bindir=/nix/store/fxal38m4gm1pxg7q3jdmfr6fxvbalyd6-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf-bin/bin --sbindir=/nix/store/fxal38m4gm1pxg7q3jdmfr6fxvbalyd6-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf-bin/sbin --includedir=/nix/store/g53spwmgvh237kg7y8065yqgmfmjvcn5-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf-dev/include --oldincludedir=/nix/store/g53spwmgvh237kg7y8065yqgmfmjvcn5-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf-dev/include --mandir=/nix/store/yr0a8pyymnih535y08d2fk49s08h1dgl-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf-man/share/man --infodir=/nix/store/fxal38m4gm1pxg7q3jdmfr6fxvbalyd6-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf-bin/share/info --docdir=/nix/store/1a8pgrw0lkqj0ssdz6d75wnkql4b34yf-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf/share/doc/cyrus-sasl --libdir=/nix/store/1a8pgrw0lkqj0ssdz6d75wnkql4b34yf-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf/lib --libexecdir=/nix/store/1a8pgrw0lkqj0ssdz6d75wnkql4b34yf-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf/libexec --localedir=/nix/store/1a8pgrw0lkqj0ssdz6d75wnkql4b34yf-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf/share/locale --with-openssl=/nix/store/m55x5c3hgk9x2rsv7bvkaz7r6rz3df1j-openssl-1.0.2p-armv6l-unknown-linux-gnueabihf-dev --with-plugindir=/nix/store/1a8pgrw0lkqj0ssdz6d75wnkql4b34yf-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf/lib/sasl2 --with-saslauthd=/run/saslauthd --enable-login --enable-shared --build=x86_64-unknown-linux-gnu --host=armv6l-unknown-linux-gnueabihf
configure: creating cache ./config.cache
checking build system type... x86_64-unknown-linux-gnu
checking host system type... armv6l-unknown-linux-gnueabihf
checking target system type... armv6l-unknown-linux-gnueabihf
checking for a BSD-compatible install... /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/install -c
checking whether build environment is sane... yes
checking for armv6l-unknown-linux-gnueabihf-strip... armv6l-unknown-linux-gnueabihf-strip
checking for a thread-safe mkdir -p... /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether UID '1000' is supported by ustar format... yes
checking whether GID '100' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking for armv6l-unknown-linux-gnueabihf-gcc... armv6l-unknown-linux-gnueabihf-gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... yes
checking for suffix of object files... o
checking whether we are using the GNU C compiler... yes
checking whether armv6l-unknown-linux-gnueabihf-gcc accepts -g... yes
checking for armv6l-unknown-linux-gnueabihf-gcc option to accept ISO C89... none needed
checking whether armv6l-unknown-linux-gnueabihf-gcc understands -c and -o together... yes
checking for style of include used by make... GNU
checking dependency style of armv6l-unknown-linux-gnueabihf-gcc... none
checking how to run the C preprocessor... armv6l-unknown-linux-gnueabihf-gcc -E
checking for gcc... gcc
checking whether we are using the GNU C compiler... (cached) yes
checking whether gcc accepts -g... yes
checking for gcc option to accept ISO C89... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking dependency style of gcc... (cached) none
checking how to run the C preprocessor... gcc -E
checking how to run the C preprocessor... armv6l-unknown-linux-gnueabihf-gcc -E
checking for gawk... (cached) gawk
checking whether ln -s works... yes
checking whether make sets $(MAKE)... (cached) yes
checking for grep that handles long lines and -e... /nix/store/a7pnidn0y95axmhhkpm3vh7ws54qa324-gnugrep-3.1/bin/grep
checking for egrep... /nix/store/a7pnidn0y95axmhhkpm3vh7ws54qa324-gnugrep-3.1/bin/grep -E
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
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking for runpath switch... -R
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/zj5pg6bcab6b5wllj87bmws432gh4sm6-gnused-4.5/bin/sed
checking for fgrep... /nix/store/a7pnidn0y95axmhhkpm3vh7ws54qa324-gnugrep-3.1/bin/grep -F
checking for ld used by armv6l-unknown-linux-gnueabihf-gcc... armv6l-unknown-linux-gnueabihf-ld
checking if the linker (armv6l-unknown-linux-gnueabihf-ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... armv6l-unknown-linux-gnueabihf-nm
checking the name lister (armv6l-unknown-linux-gnueabihf-nm) interface... BSD nm
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-unknown-linux-gnu file names to armv6l-unknown-linux-gnueabihf format... func_convert_file_noop
checking how to convert x86_64-unknown-linux-gnu file names to toolchain format... func_convert_file_noop
checking for armv6l-unknown-linux-gnueabihf-ld option to reload object files... -r
checking for armv6l-unknown-linux-gnueabihf-objdump... armv6l-unknown-linux-gnueabihf-objdump
checking how to recognize dependent libraries... pass_all
checking for armv6l-unknown-linux-gnueabihf-dlltool... armv6l-unknown-linux-gnueabihf-dlltool
checking how to associate runtime and link libraries... printf %s\n
checking for armv6l-unknown-linux-gnueabihf-ar... armv6l-unknown-linux-gnueabihf-ar
checking for archiver @FILE support... @
checking for armv6l-unknown-linux-gnueabihf-strip... (cached) armv6l-unknown-linux-gnueabihf-strip
checking for armv6l-unknown-linux-gnueabihf-ranlib... armv6l-unknown-linux-gnueabihf-ranlib
checking command to parse armv6l-unknown-linux-gnueabihf-nm output from armv6l-unknown-linux-gnueabihf-gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/dd
checking how to truncate binary pipes... /nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/dd bs=4096 count=1
checking for armv6l-unknown-linux-gnueabihf-mt... no
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if armv6l-unknown-linux-gnueabihf-gcc supports -fno-rtti -fno-exceptions... no
checking for armv6l-unknown-linux-gnueabihf-gcc option to produce PIC... -fPIC -DPIC
checking if armv6l-unknown-linux-gnueabihf-gcc PIC flag -fPIC -DPIC works... yes
checking if armv6l-unknown-linux-gnueabihf-gcc static flag -static works... no
checking if armv6l-unknown-linux-gnueabihf-gcc supports -c -o file.o... yes
checking if armv6l-unknown-linux-gnueabihf-gcc supports -c -o file.o... (cached) yes
checking whether the armv6l-unknown-linux-gnueabihf-gcc linker (armv6l-unknown-linux-gnueabihf-ld) supports shared libraries... yes
checking whether -lc should be explicitly linked in... no
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking sys/socket.h usability... yes
checking sys/socket.h presence... yes
checking for sys/socket.h... yes
checking ws2tcpip.h usability... no
checking ws2tcpip.h presence... no
checking for ws2tcpip.h... no
checking for socket... yes
checking for connect... yes
checking for res_search... no
checking for dn_expand... no
checking for dns_lookup... no
checking DB path to use... /etc/sasldb2
checking db.h usability... yes
checking db.h presence... yes
checking for db.h... yes
checking DB library to use... berkeley
checking if DB handle is kept open in SASLDB... no
checking for dlopen in -ldl... yes
checking PRNG to use... /dev/urandom
checking for nm... armv6l-unknown-linux-gnueabihf-nm
checking for underscore before symbols... no
checking for syslog... yes
checking if I should include saslauthd... /run/saslauthd
checking to include Courier authdaemond support... /dev/null
checking if I should include pwcheck... no
checking if I should include the alwaystrue verifier... no
checking if we should enable sasl_checkapop... enabled
checking CRAM-MD5... enabled
checking size of long... 4
checking what directory libraries are found in... lib
checking for RSAPublicEncrypt in -lrsaref... no
checking openssl/evp.h usability... yes
checking openssl/evp.h presence... yes
checking for openssl/evp.h... yes
checking for EVP_DigestInit in -lcrypto... yes
checking for SHA256 in -lcrypto... yes
checking for OpenSSL... yes
checking for des_cbc_encrypt in -lcrypto... no
checking for DES_cbc_encrypt in -lcrypto... yes
checking openssl/des.h usability... yes
checking openssl/des.h presence... yes
checking for openssl/des.h... yes
checking DIGEST-MD5... enabled
checking SCRAM... enabled
checking OTP... enabled
checking for opiechallenge in -lopie... no
checking for OPIE... no
checking SRP... disabled
checking KERBEROS_V4... disabled
checking for crypt... no
checking for crypt in -lcrypt... yes
checking gssapi.h usability... yes
checking gssapi.h presence... yes
checking for gssapi.h... yes
checking gssapi/gssapi_ext.h usability... yes
checking gssapi/gssapi_ext.h presence... yes
checking for gssapi/gssapi_ext.h... yes
checking for res_search in -lresolv... no
checking for gss_unwrap in -lgssapi... no
checking for gss_unwrap in -lgssapi_krb5... yes
checking GSSAPI... with implementation mit
checking for res_search in -lresolv... (cached) no
checking for gsskrb5_register_acceptor_identity... no
checking gssapi/gssapi_krb5.h usability... yes
checking gssapi/gssapi_krb5.h presence... yes
checking for gssapi/gssapi_krb5.h... yes
checking whether gsskrb5_register_acceptor_identity is declared... yes
checking for gss_decapsulate_token... yes
checking for gss_encapsulate_token... yes
checking for gss_oid_equal... yes
checking for gss_get_name_attribute... yes
checking for gss_inquire_sec_context_by_oid... yes
checking for SPNEGO support in GSSAPI libraries... configure: error: in `/build/cyrus-sasl-2.1.27':
configure: error: cannot run test program while cross compiling
See `config.log' for more details
builder for '/nix/store/3dryxjp3jcc8m0xr15xkcqq9m0f2yq6y-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf.drv' failed with exit code 1
error: build of '/nix/store/3dryxjp3jcc8m0xr15xkcqq9m0f2yq6y-cyrus-sasl-2.1.27-armv6l-unknown-linux-gnueabihf.drv' failed```

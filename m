From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 03:16:40 +0000
Message-ID: <487497.rc2772064673@nixpkgs.nixlore.dev>
In-Reply-To: <487497.rc2772021486@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.rc2772021486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r2772064673
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206031640._pOlPTr2BbNe_2Arb5UrnhEFufU5-NTEl5cJXCjFeeI@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -90,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  postFixup = lib.optionals withLuks2ExternalTokens ''
> +    patchelf --add-rpath "${systemd}/lib/cryptsetup" $out/lib/libcryptsetup.so

Rejected. Writing it this way will cause a compilation error.
```
  ++ lib.optionals withLuks2ExternalTokens [
    # patchelf --add-rpath "${systemd}/lib/cryptsetup" $out/lib/libcryptsetup.so
    "--with-luks2-external-tokens-path=/run/current-system/sw/lib/cryptsetup"
  ]
```
Logs
```
cryptsetup> /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin/mkdir -p -m 0755 //run/current-system/sw/lib/cryptsetup
cryptsetup>  /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin/mkdir -p '/nix/store/n6lg84d8bai9bzmry2ji97mwxrxfqj8v-cryptsetup-2.8.3/lib'
cryptsetup>  /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin/mkdir -p '/nix/store/zqxdqbayp6nxdx9dc2nrwklyi7jyfb50-cryptsetup-2.8.3-dev/include'
cryptsetup> mkdir: cannot create directory '//run/current-system': Permission denied
cryptsetup>  /nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash ./libtool   --mode=install /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin/install -c   libcryptsetup.la '/nix/store/n6lg84d8bai9bzmry2ji97mwxrxfqj8v-cryptsetup-2.8.3/lib'
cryptsetup> make[2]: *** [Makefile:3472: install-data-local] Error 1
cryptsetup> make[2]: *** Waiting for unfinished jobs....
cryptsetup>  /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin/mkdir -p '/nix/store/9xp1mbs4sxgvs7gsvrhr4bk5ilqjb9s8-cryptsetup-2.8.3-man/share/man/man8'
cryptsetup>  /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin/install -c -m 644 lib/libcryptsetup.h '/nix/store/zqxdqbayp6nxdx9dc2nrwklyi7jyfb50-cryptsetup-2.8.3-dev/include'
cryptsetup>  /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin/install -c -m 644 man/cryptsetup.8 man/cryptsetup-open.8 man/cryptsetup-close.8 man/cryptsetup-reencrypt.8 man/cryptsetup-status.8 man/cryptsetup-resize.8 man/cryptsetup-refresh.8 man/cryptsetup-luksFormat.8 man/cryptsetup-luksSuspend.8 man/cryptsetup-luksResume.8 man/cryptsetup-luksAddKey.8 man/cryptsetup-luksRemoveKey.8 man/cryptsetup-luksConvertKey.8 man/cryptsetup-luksKillSlot.8 man/cryptsetup-luksChangeKey.8 man/cryptsetup-erase.8 man/cryptsetup-luksUUID.8 man/cryptsetup-isLuks.8 man/cryptsetup-luksDump.8 man/cryptsetup-luksHeaderBackup.8 man/cryptsetup-luksHeaderRestore.8 man/cryptsetup-token.8 man/cryptsetup-convert.8 man/cryptsetup-config.8 man/cryptsetup-tcryptDump.8 man/cryptsetup-bitlkDump.8 man/cryptsetup-fvault2Dump.8 man/cryptsetup-repair.8 man/cryptsetup-benchmark.8 man/veritysetup.8 man/integritysetup.8 man/cryptsetup-create.8 man/cryptsetup-plainOpen.8 man/cryptsetup-luksOpen.8 man/cryptsetup-loopaesOpen.8 man/cryptsetup-tcryptOpen.8 man/cryptsetup-bitlkOpen.8 man/cryptsetup-fvault2Open.8 man/cryptsetup-luksErase.8 '/nix/store/9xp1mbs4sxgvs7gsvrhr4bk5ilqjb9s8-cryptsetup-2.8.3-man/share/man/man8'
cryptsetup> libtool: install: /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin/install -c .libs/libcryptsetup.so.12.11.0 /nix/store/n6lg84d8bai9bzmry2ji97mwxrxfqj8v-cryptsetup-2.8.3/lib/libcryptsetup.so.12.11.0
cryptsetup> libtool: install: (cd /nix/store/n6lg84d8bai9bzmry2ji97mwxrxfqj8v-cryptsetup-2.8.3/lib && { ln -s -f libcryptsetup.so.12.11.0 libcryptsetup.so.12 || { rm -f libcryptsetup.so.12 && ln -s libcryptsetup.so.12.11.0 libcryptsetup.so.12; }; })
cryptsetup> libtool: install: (cd /nix/store/n6lg84d8bai9bzmry2ji97mwxrxfqj8v-cryptsetup-2.8.3/lib && { ln -s -f libcryptsetup.so.12.11.0 libcryptsetup.so || { rm -f libcryptsetup.so && ln -s libcryptsetup.so.12.11.0 libcryptsetup.so; }; })
cryptsetup> libtool: install: /nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin/install -c .libs/libcryptsetup.lai /nix/store/n6lg84d8bai9bzmry2ji97mwxrxfqj8v-cryptsetup-2.8.3/lib/libcryptsetup.la
cryptsetup> libtool: finish: PATH="/nix/store/rvp7qlpf5jqvdckjy1afjb6aha6j8dxg-pkg-config-wrapper-0.29.2/bin:/nix/store/c2p7haf4zzkbrir9zs662r68c5dmylbq-patchelf-0.15.2/bin:/nix/store/a245z3cvf9x9sn0xlk6k8j9xhxbhda1z-gcc-wrapper-15.2.0/bin:/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/bin:/nix/store/0bdqq2z98kg2hfn3k60if6pb5fd5p10h-glibc-2.42-47-bin/bin:/nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin:/nix/store/i6ppbrlpp6yki8qvka7nyv091xa8dchx-binutils-wrapper-2.44/bin:/nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin:/nix/store/sh2qlacbs0bszyy7dkxckl1l9qqw9gpq-lvm2-2.03.38-bin/bin:/nix/store/1p8kvf8pyqb8h85f81vhahyj04wjzv5d-openssl-3.6.0-bin/bin:/nix/store/99212qy5fiz2kwlsfhm4xav727brhsf2-util-linux-minimal-2.41.3-bin/bin:/nix/store/fzd8kcjzfhjcgxg5zac6wq5n57pa75rn-libargon2-20190702/bin:/nix/store/i2vmgx46q9hd3z6rigaiman3wl3i2gc4-coreutils-9.9/bin:/nix/store/16wfacfgap3chf7mcjnd8dwi85dj4qqi-findutils-4.10.0/bin:/nix/store/3p87h6dn5i87i3iq9364imzbqgwvkg2p-diffutils-3.12/bin:/nix/store/ryz8kcrm2bxpccllfqlb7qldsfnqp5c2-gnused-4.9/bin:/nix/store/02vv0r262agf9j5n2y1gmbjvdf12zkl0-gnugrep-3.12/bin:/nix/store/2xq9rayckw8zq26k274xxlikn77jn60j-gawk-5.3.2/bin:/nix/store/qyg62bc2xnpwz0fa9prqxvvk00zj4g9q-gnutar-1.35/bin:/nix/store/84yyzmxs7mb8nhkvcfv9n1l9irpb6mnq-gzip-1.14/bin:/nix/store/90yw24gqmwph4xjp4mqhpx1y1gcrvqla-bzip2-1.0.8-bin/bin:/nix/store/vbah5c4rzy1q1hbqhginyxjhj8d4dj8j-gnumake-4.4.1/bin:/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin:/nix/store/wwij6563c6wbg4kzgjhng7vlhf7api19-patch-2.8/bin:/nix/store/zys6d102zp171wpwcs08g632886w2qxs-xz-5.8.2-bin/bin:/nix/store/nyy0bvgjwd98x7ih8pl6pr79qjljgsf7-file-5.45/bin:/sbin" ldconfig -n /nix/store/n6lg84d8bai9bzmry2ji97mwxrxfqj8v-cryptsetup-2.8.3/lib
cryptsetup> ----------------------------------------------------------------------
cryptsetup> Libraries have been installed in:
cryptsetup>    /nix/store/n6lg84d8bai9bzmry2ji97mwxrxfqj8v-cryptsetup-2.8.3/lib
cryptsetup>
cryptsetup> If you ever happen to want to link against installed libraries
cryptsetup> in a given directory, LIBDIR, you must either use libtool, and
cryptsetup> specify the full pathname of the library, or use the '-LLIBDIR'
cryptsetup> flag during linking and do at least one of the following:
cryptsetup>    - add LIBDIR to the 'LD_LIBRARY_PATH' environment variable
cryptsetup>      during execution
cryptsetup>    - add LIBDIR to the 'LD_RUN_PATH' environment variable
cryptsetup>      during linking
cryptsetup>    - use the '-Wl,-rpath -Wl,LIBDIR' linker flag
cryptsetup>
cryptsetup> See any operating system documentation about shared libraries for
cryptsetup> more information, such as the ld(1) and ld.so(8) manual pages.
cryptsetup> ----------------------------------------------------------------------
cryptsetup> make[2]: Leaving directory '/build/cryptsetup-2.8.3'
cryptsetup> make[1]: *** [Makefile:3082: install-am] Error 2
cryptsetup> make[1]: Leaving directory '/build/cryptsetup-2.8.3'
cryptsetup> make: *** [Makefile:2759: install-recursive] Error 1

```

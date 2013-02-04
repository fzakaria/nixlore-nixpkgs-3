From: "johnnyangle" <johnnyangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-7.0.4-binary build failure: ghc-cabal unsupported operation
Date: Mon, 04 Feb 2013 19:06:14 +0000
Message-ID: <286.c13093255@nixpkgs.nixlore.dev>
In-Reply-To: <286@nixpkgs.nixlore.dev>
References: <286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286#issuecomment-13093255
X-GitHub-Login: johnnyangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aforementioned file does not exist, but I think this is what you wanted:

$ ldd
/import/c/w/cmhoward2/theta/nixstore/27c1qbk44dcqzazh21h3clmbj6i4mjld-ghc-7.0.4-binary/lib/ghc-7.0.4/ghc
/import/c/w/cmhoward2/theta/nixstore/27c1qbk44dcqzazh21h3clmbj6i4mjld-ghc-7.0.4-binary/lib/ghc-7.0.4/ghc:
/lib64/libc.so.6: version `GLIBC_2.7' not found (required by
/import/c/w/cmhoward2/theta/nixstore/27c1qbk44dcqzazh21h3clmbj6i4mjld-ghc-7.0.4-binary/lib/ghc-7.0.4/ghc)
/import/c/w/cmhoward2/theta/nixstore/27c1qbk44dcqzazh21h3clmbj6i4mjld-ghc-7.0.4-binary/lib/ghc-7.0.4/ghc:
/lib64/libc.so.6: version`GLIBC_2.9' not found (required by
/import/c/w/cmhoward2/theta/nixstore/27c1qbk44dcqzazh21h3clmbj6i4mjld-ghc-7.0.4-binary/lib/ghc-7.0.4/ghc)
/import/c/w/cmhoward2/theta/nixstore/27c1qbk44dcqzazh21h3clmbj6i4mjld-ghc-7.0.4-binary/lib/ghc-7.0.4/ghc:
/lib64/libc.so.6: version `GLIBC_2.7' not found (required by
/import/c/w/cmhoward2/theta/nixstore/9naydfn1bwkd768kijk1m19gngzn8f70-gmp-4.3.2/lib/libgmp.so.3)
        linux-vdso.so.1 =>  (0x00007fffb1264000)
        libncursesw.so.5 =>
/import/c/w/cmhoward2/theta/nixstore/09hla3b55mqhgiw82dxbj5azin8d8amr-ncurses-5.9/lib/libncursesw.so.5
(0x00002b887cd80000)
        librt.so.1 => /lib64/librt.so.1 (0x00002b887d00a000)
        libutil.so.1 => /lib64/libutil.so.1 (0x00002b887d214000)
        libdl.so.2 => /lib64/libdl.so.2 (0x00002b887d417000)
        libgmp.so.3 =>
/import/c/w/cmhoward2/theta/nixstore/9naydfn1bwkd768kijk1m19gngzn8f70-gmp-4.3.2/lib/libgmp.so.3
(0x00002b887d61b000)
        libm.so.6 => /lib64/libm.so.6 (0x00002b887d86f000)
        libpthread.so.0 => /lib64/libpthread.so.0 (0x00002b887daf2000)
        libc.so.6 => /lib64/libc.so.6 (0x00002b887dd0e000)

/import/c/w/cmhoward2/theta/nixstore/np430490l3fq8l50rc668vidd6r12agq-glibc-2.13/lib/ld-linux-x86-64.so.2
=> /lib64/ld-linux-x86-64.so.2 (0x00002b887cb62000)

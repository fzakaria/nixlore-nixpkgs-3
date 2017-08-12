From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoinarmory: init at 0.96.1
Date: Sat, 12 Aug 2017 08:54:18 +0000
Message-ID: <27974.c321967360@nixpkgs.nixlore.dev>
In-Reply-To: <27974@nixpkgs.nixlore.dev>
References: <27974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27974#issuecomment-321967360
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fcgi is missing in `ArmoryDB`
```
ldd ./ArmoryDB
        linux-vdso.so.1 =>  (0x00007fff699e9000)
        libstdc++.so.6 => /nix/store/vzbrk9ic04h3243rk8ymckb611pkjkkd-gcc-5.4.0-lib/lib/../lib64/libstdc++.so.6 (0x00007fb26c954000)
        libfcgi.so.0 => not found
        libnsl.so.1 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libnsl.so.1 (0x00007fb26c735000)
        libpthread.so.0 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libpthread.so.0 (0x00007fb26c517000)
        libm.so.6 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libm.so.6 (0x00007fb26c203000)
        libgcc_s.so.1 => /nix/store/vzbrk9ic04h3243rk8ymckb611pkjkkd-gcc-5.4.0-lib/lib/../lib64/libgcc_s.so.1 (0x00007fb26bfec000)
        libc.so.6 => /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/libc.so.6 (0x00007fb26bc4f000)
        /nix/store/s7dw1yngwiskqa2ac1bkc6m9g7740agg-glibc-2.25/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x000055b0853de000)
```

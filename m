From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Sun, 02 Jun 2019 09:28:44 +0000
Message-ID: <62314.c498014730@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-498014730
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the same approach to gnat6 leads even further &ndash; several minutes of compilation:
```
/nix/store/15vi6br717ndj6vd1cwqhc9pgvk2i5hy-binutils-2.31.1/bin/ld: cannot find crt1.o: No such file or directo
ry
/nix/store/15vi6br717ndj6vd1cwqhc9pgvk2i5hy-binutils-2.31.1/bin/ld: cannot find crti.o: No such file or directo
ry
collect2: error: ld returned 1 exit status
gnatlink: error when calling /build/build/gcc/xg++
make[3]: *** [../gcc-interface/Makefile:2626: common-tools] Error 4
make[3]: Leaving directory '/build/build/gcc/ada/tools'
make[2]: *** [Makefile:197: gnattools-native] Error 2
make[2]: Leaving directory '/build/build/gnattools'
make[1]: *** [Makefile:11308: all-gnattools] Error 2
```
Commit 8bd9463ae.

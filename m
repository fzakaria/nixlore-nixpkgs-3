From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnijfilter-common: add generic build method for Canon printer drivers (help needed)
Date: Wed, 06 May 2020 14:05:46 +0000
Message-ID: <87083.c624670244@nixpkgs.nixlore.dev>
In-Reply-To: <87083@nixpkgs.nixlore.dev>
References: <87083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87083#issuecomment-624670244
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now this fails for me:

```
gcc  -O2 -L../..//libs_bin64  -o cif bjferror.o bjfilter.o bjfimage.o bjfoption.o bjfpos.o bjfrcaccess.o getipc.o bjflist.o -lcnbpcmcm -lcnbpess -lm -ldl -ltiff -lpng -lcnbpcnclapi -lcnbpcnclbjcmd -lcnbpcnclui -lpopt 
/nix/store/sq2b0dqlq243mqn4ql5h36xmpplyy20k-binutils-2.31.1/bin/ld: cannot find -lcnbpcmcm
/nix/store/sq2b0dqlq243mqn4ql5h36xmpplyy20k-binutils-2.31.1/bin/ld: cannot find -lcnbpess
collect2: error: ld returned 1 exit status
```

From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lwan: use jemalloc (not just ignored buildInput), but not w/musl
Date: Mon, 21 Mar 2022 16:44:28 +0000
Message-ID: <79970.c1074141748@nixpkgs.nixlore.dev>
In-Reply-To: <79970@nixpkgs.nixlore.dev>
References: <79970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79970#issuecomment-1074141748
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your feedback, updated this to latest tree and addressed review feedback.

Included another commit to fix build w/musl (not needed previously), disabling PIE in our hardening, not sure if issue with our musl toolchain or what.  lwan itself checks for and uses `-no-pie` while building, if that's relevant.

Without that change, FWIW, it fails with this:

```
/nix/store/cv3vpyz5p0ny2cdcsc65dyz1vwg28nb9-binutils-2.35.2/bin/ld: /nix/store/6jwdsxmvjm4l59q1ia0sy0adppchy3dg-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-musl/10.3.0/crtbegin.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a PIE object
/nix/store/cv3vpyz5p0ny2cdcsc65dyz1vwg28nb9-binutils-2.35.2/bin/ld: /nix/store/6jwdsxmvjm4l59q1ia0sy0adppchy3dg-gcc-10.3.0/lib/gcc/x86_64-unknown-linux-musl/10.3.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a PIE object; recompile with -fPIE
```

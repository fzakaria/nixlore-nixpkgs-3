From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 2+ weeks
Date: Tue, 12 Apr 2016 00:25:09 +0000
Message-ID: <14595.c208637712@nixpkgs.nixlore.dev>
In-Reply-To: <14595@nixpkgs.nixlore.dev>
References: <14595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14595#issuecomment-208637712
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't find a `prePatch` section that I can hook to but I suspect that adding

``` Makefile
$(obj)/qat_asym_algs.o: $(obj)/qat_rsaprivkey-asn1.h $(obj)/qat_rsapubkey-asn1.h
```

to `drivers/crypto/qat/qat_common/Makefile` ought to fix this problem.

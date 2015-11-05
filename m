From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Thu, 05 Nov 2015 13:39:17 +0000
Message-ID: <10834.c154060833@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-154060833
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I retried the build and I'm getting errors which don't seem to be haswell-specific:

```
Undefined symbols for architecture x86_64:
  "__gfortran_concat_string", referenced from:
      _sgesvd_ in libopenblasp-r0.2.15.a(sgesvd.o)
      _shseqr_ in libopenblasp-r0.2.15.a(shseqr.o)
      _sormbr_ in libopenblasp-r0.2.15.a(sormbr.o)
      _sormhr_ in libopenblasp-r0.2.15.a(sormhr.o)
      _sormlq_ in libopenblasp-r0.2.15.a(sormlq.o)
      _sormql_ in libopenblasp-r0.2.15.a(sormql.o)
      _sormqr_ in libopenblasp-r0.2.15.a(sormqr.o)
      ...
  "__gfortran_etime", referenced from:
      _second_ in libopenblasp-r0.2.15.a(second_INT_ETIME.o)
      _dsecnd_ in libopenblasp-r0.2.15.a(dsecnd_INT_ETIME.o)
  "__gfortran_pow_r4_i8", referenced from:
      _sggbal_ in libopenblasp-r0.2.15.a(sggbal.o)
      _sgeequb_ in libopenblasp-r0.2.15.a(sgeequb.o)
      _ssyequb_ in libopenblasp-r0.2.15.a(ssyequb.o)
      _spoequb_ in libopenblasp-r0.2.15.a(spoequb.o)
      _sgbequb_ in libopenblasp-r0.2.15.a(sgbequb.o)
      _cggbal_ in libopenblasp-r0.2.15.a(cggbal.o)
      _clargv_ in libopenblasp-r0.2.15.a(clargv.o)
```

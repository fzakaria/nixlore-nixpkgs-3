From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems compiling with GHC API
Date: Wed, 02 Dec 2015 13:42:39 +0000
Message-ID: <11400.c161292812@nixpkgs.nixlore.dev>
In-Reply-To: <11400@nixpkgs.nixlore.dev>
References: <11400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11400#issuecomment-161292812
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remove the `-ghc7.10.2` suffixes from the linking GHC-API linking command then it works. Here is the contents of the `rts` directory:

```
libCffi.a
libCffi_debug.a
libCffi_l.a
libCffi_p.a
libCffi_thr.a
libCffi_thr_debug.a
libCffi_thr_l.a
libCffi_thr_p.a
libHSrts-ghc7.10.2.dylib
libHSrts.a
libHSrts_debug-ghc7.10.2.dylib
libHSrts_debug.a
libHSrts_l-ghc7.10.2.dylib
libHSrts_l.a
libHSrts_p.a
libHSrts_thr-ghc7.10.2.dylib
libHSrts_thr.a
libHSrts_thr_debug-ghc7.10.2.dylib
libHSrts_thr_debug.a
libHSrts_thr_l-ghc7.10.2.dylib
libHSrts_thr_l.a
libHSrts_thr_p.a
libffi.dylib
```

It seems that only the dynamic libraries have a `-ghc7.10.2` suffix.

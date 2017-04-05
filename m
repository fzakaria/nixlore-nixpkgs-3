From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker errors when using base32-bytestring and bits-extras haskell packages on 17.03?
Date: Wed, 05 Apr 2017 17:55:55 +0000
Message-ID: <24647.c291943709@nixpkgs.nixlore.dev>
In-Reply-To: <24647@nixpkgs.nixlore.dev>
References: <24647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24647#issuecomment-291943709
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As, at least to my limited understanding, this is related to gcc's intrinsics I tried creating a haskell package set that would use a different gcc version. For 4.9 that attempt yielded:

```
[1 of 1] Compiling Main             ( src/Main.hs, dist/build/otp-auth/otp-auth-tmp/Main.o )
Linking dist/build/otp-auth/otp-auth ...
/nix/store/zvmzav054zjz46wr7wi3gb9ll0zqc1w7-base32-bytestring-0.2.1.0/lib/ghc-8.0.1/base32-bytestring-0.2.1.0/libHSbase32-bytestring-0.2.1.0-3EHiASbWOSL28I6mxbBwBg.a(Internal__34.o):(.text+0x240): undefined reference to `bswap64'
/nix/store/zvmzav054zjz46wr7wi3gb9ll0zqc1w7-base32-bytestring-0.2.1.0/lib/ghc-8.0.1/base32-bytestring-0.2.1.0/libHSbase32-bytestring-0.2.1.0-3EHiASbWOSL28I6mxbBwBg.a(Internal__34.o):(.text+0x38b): undefined reference to `bswap32'
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
```

and for 4.8 and 4.5:

```
Setup: Missing dependency on a foreign library:
* Missing C library: gcc_s
```

during cabal configure stage :-(.
In the end I modified my code to use a different library so not sure if this is worth keeping open.

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: make machine configuration configurable
Date: Fri, 19 Apr 2019 18:48:30 +0000
Message-ID: <59225.c484984357@nixpkgs.nixlore.dev>
In-Reply-To: <59225@nixpkgs.nixlore.dev>
References: <59225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59225#issuecomment-484984357
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth for reference here is the issue I am getting with armv7l-hf-multiplatform:

```
  /nix/store/i7q6m9xyny1r98k5lzd1s7bpzjnnsya9-armv7l-unknown-linux-gnueabihf-binutils-2.31.1/bin/armv7l-unknown-linux-gnueabihf-ld: error: /build/build/elf/librtld.map.o uses VFP register arguments, /nix/store/w1d8rcsfcvawrn7dhj60yhlw3pw6lh45-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-7.4.0/lib/gcc/armv7l-unknown-linux-gnueabihf/7.4.0/libgcc.a(_udivmoddi4.o) does not
  /nix/store/i7q6m9xyny1r98k5lzd1s7bpzjnnsya9-armv7l-unknown-linux-gnueabihf-binutils-2.31.1/bin/armv7l-unknown-linux-gnueabihf-ld: failed to merge target specific data of file /nix/store/w1d8rcsfcvawrn7dhj60yhlw3pw6lh45-armv7l-unknown-linux-gnueabihf-stage-static-gcc-debug-7.4.0/lib/gcc/armv7l-unknown-linux-gnueabihf/7.4.0/libgcc.a(_udivmoddi4.o)
```

This looks bad - it should be using hard floats here but somehow libgcc is built without them!

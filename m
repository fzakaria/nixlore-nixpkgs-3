From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: optimising store breaks ruby?
Date: Thu, 25 Sep 2014 01:08:26 +0000
Message-ID: <4266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4266
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, https://github.com/NixOS/nixpkgs/pull/4257 seems to stop ruby building.  It builds fine for me at 39d93963808c60da0403402a55edb32e83621bcb, but at ad3591cd9db6594cf876d5401e64eed50e012d83, I see this:

```
building us_ascii.o
compiling ./enc/us_ascii.c
building enc/unicode/name2ctype.h
/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21/bin/mkdir -p enc/unicode
+ cp enc/unicode/name2ctype.h.blt enc/unicode/name2ctype.h
cp: 'enc/unicode/name2ctype.h.blt' and 'enc/unicode/name2ctype.h' are the same file
make: *** [enc/unicode/name2ctype.h] Error 1
note: keeping build directory `/tmp/nix-build-ruby-1.9.3-p547.drv-1'
builder for `/nix/store/sc1d6n8x7vfvxiyagmmw336z2y0mcygz-ruby-1.9.3-p547.drv' failed with exit code 2
error: build of `/nix/store/sc1d6n8x7vfvxiyagmmw336z2y0mcygz-ruby-1.9.3-p547.drv' failed
```

I tried building twice just to be sure (though I can't confirm the error was the same the first time).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4266

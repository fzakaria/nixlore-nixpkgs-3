From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxhexeditor: adding version 0.22
Date: Fri, 29 Aug 2014 17:39:19 +0000
Message-ID: <3719.c53907292@nixpkgs.nixlore.dev>
In-Reply-To: <3719@nixpkgs.nixlore.dev>
References: <3719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3719#issuecomment-53907292
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not build for me:

```
[shana@lenalee:~/programming/nixpkgs]$ for i in 'wxhexeditor'; do nix-build ~/programming/nixpkgs -o "/tmp/$i" -A "pkgs.$i" --pure; done
these derivations will be built:
  /nix/store/lmz1cg15007jk4kypg47k90g96yjpvcy-wxHexEditor-v0.22.drv
building path(s) `/nix/store/8k5k14518739nzc0x4h25d4lg7hwjp4r-wxHexEditor-v0.22'
building /nix/store/8k5k14518739nzc0x4h25d4lg7hwjp4r-wxHexEditor-v0.22
unpacking sources
unpacking source archive /nix/store/9zysxj1bj8nqwq5152kyx9y0lx2j8l9i-wxHexEditor-v0.22-src.tar.bz2
source root is wxHexEditor
patching sources
configuring
building
building udis86/libudis86/.libs/libudis86.a
 cd udis86;./autogen.sh
/bin/sh: ./autogen.sh: /bin/bash: bad interpreter: No such file or directory
make: *** [udis86/libudis86/.libs/libudis86.a] Error 126
builder for `/nix/store/lmz1cg15007jk4kypg47k90g96yjpvcy-wxHexEditor-v0.22.drv' failed with exit code 2
error: build of `/nix/store/lmz1cg15007jk4kypg47k90g96yjpvcy-wxHexEditor-v0.22.drv' failed
```

This is on top of current master. Please improve your expression, such as the `/bin/bash` reference.

From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdrop: 2018-11-13 -> 2019-10-04
Date: Tue, 19 Nov 2019 19:50:43 +0000
Message-ID: <72827.r319308584@nixpkgs.nixlore.dev>
In-Reply-To: <72827@nixpkgs.nixlore.dev>
References: <72827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72827#pullrequestreview-319308584
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

When I try and test this I get the following:

```
[red@apophenia:~/projects/nixpkgs]$ hub pr checkout 72827
Switched to branch 'patch-1'

[red@apophenia:~/projects/nixpkgs]$ nix-shell -I nixpkgs=. -p tdrop
these derivations will be built:
  /nix/store/v9glk5lbdv9dvmj0a3kc4rdb3ql8q16p-source.drv
  /nix/store/bq06y0my14gf2szf3jf67wq5i3sbkm2k-tdrop-unstable-2019-10-04.drv
building '/nix/store/v9glk5lbdv9dvmj0a3kc4rdb3ql8q16p-source.drv'...

trying https://github.com/noctuid/tdrop/archive/60435d240f47719a69ab1f7b2be68ca3ef1df1df.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   155    0   155    0     0    987      0 --:--:-- --:--:-- --:--:--   981
100 19318    0 19318    0     0  54416      0 --:--:-- --:--:-- --:--:-- 54416
unpacking source archive /build/60435d240f47719a69ab1f7b2be68ca3ef1df1df.tar.gz
building '/nix/store/bq06y0my14gf2szf3jf67wq5i3sbkm2k-tdrop-unstable-2019-10-04.drv'...
unpacking sources
unpacking source archive /nix/store/ni0i2c7xnk8fldhg3p17bnd721d8hf40-source
source root is source
patching sources
configuring
no configure script, doing nothing
installing
install flags: SHELL=/nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin/bash PREFIX=\$\(out\) install
# 755 is default
install -D -m 755 tdrop "/nix/store/vajr5lg3vgbd8anaqc95g00jnnj9ga3f-tdrop-unstable-2019-10-04/bin"/tdrop
install -D -m 644 tdrop.1 "/nix/store/vajr5lg3vgbd8anaqc95g00jnnj9ga3f-tdrop-unstable-2019-10-04/share/man"/man1/tdrop.1
install -D -m 644 LICENSE "/nix/store/vajr5lg3vgbd8anaqc95g00jnnj9ga3f-tdrop-unstable-2019-10-04/share/licenses"/tdrop/LICENSE
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vajr5lg3vgbd8anaqc95g00jnnj9ga3f-tdrop-unstable-2019-10-04
gzipping man pages under /nix/store/vajr5lg3vgbd8anaqc95g00jnnj9ga3f-tdrop-unstable-2019-10-04/share/man/
strip is /nix/store/cg0k49h66nkdqx6ccwnqr0i4q0fnfznc-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vajr5lg3vgbd8anaqc95g00jnnj9ga3f-tdrop-unstable-2019-10-04/bin
patching script interpreter paths in /nix/store/vajr5lg3vgbd8anaqc95g00jnnj9ga3f-tdrop-unstable-2019-10-04
/nix/store/vajr5lg3vgbd8anaqc95g00jnnj9ga3f-tdrop-unstable-2019-10-04/bin/.tdrop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin/bash"
checking for references to /build/ in /nix/store/vajr5lg3vgbd8anaqc95g00jnnj9ga3f-tdrop-unstable-2019-10-04...

[nix-shell:~/projects/nixpkgs]$ tdrop
The program should be in PATH and not contain flags.

```

What am I missing?

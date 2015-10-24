From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrapper: buggy cflags and ldflags
Date: Sat, 24 Oct 2015 14:03:58 +0000
Message-ID: <10574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10574
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a fallout from gcc -> cc rename &ndash;  we do

``` bash
echo "$ccLDFlags" > $out/nix-support/cc-ldflags
echo "$ccCFlags" > $out/nix-support/cc-cflags
```

but then we

``` bash
if [ -e @out@/nix-support/gcc-cflags ]; then
    export NIX_CFLAGS_COMPILE="$(cat @out@/nix-support/cc-cflags) $NIX_CFLAGS_COMPILE"
fi

if [ -e @out@/nix-support/gcc-ldflags ]; then
    export NIX_LDFLAGS+=" $(cat @out@/nix-support/cc-ldflags)"
fi
```

This affects all active branches, including 15.09. I'm not sure yet about the implications of this bug, and it might be small ATM, as in default setting I only see `-L${gcc}/lib` in cc-ldflags and cc-clfags is empty. (My context is bad linking of libstdc++ after splitting gcc.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10574

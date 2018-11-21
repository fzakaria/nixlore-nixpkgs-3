From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autoconf 2.69 doesn't cross compile
Date: Wed, 21 Nov 2018 08:59:24 +0000
Message-ID: <50872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50872
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
 output '/nix/store/x98hmdqxhskcj4r7py8dpx5i92bjply3-autoconf-2.69-armv6l-unknown-linux-gnueabihf' is not allowed to refer to the following paths:
       /nix/store/3slr7z6s497z36x3dlkh6g8l7d8jkn6x-perl-5.28.0
       /nix/store/gbf0s6x2sg753k2km8p55nwfy53dx0s1-gnum4-1.4.18
```
Hello @matthewbauer ,

Thnx for the docbook quick fix, much appreciated. Last night I had the above.

Current drv is below:
```
  nativeBuildInputs = [ m4 perl ];
  buildInputs = [ m4 ];
```

Adding
```
 depsBuildBuild = [ buildPackages.perl buildPackages.m4 ];
```

seems to fix it. Im a little bit confused about nativeBuildInputs at this very moment, Why does it leak just like this? I hope this is particular to autoconf.

Maybe it is supposed to be propagatedNativeBuildInputs = [ m4 perl ]; ?

best.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50872

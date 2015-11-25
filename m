From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Wed, 25 Nov 2015 15:12:32 +0000
Message-ID: <11254.c159636614@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-159636614
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `preInstall` hook of fcitx-qt5:

```
    substituteInPlace platforminputcontext/cmake_install.cmake \
       --replace ${qt5.base} $out
```

fails for me.

it seems that in the generated cmake_install.cmake file,
a qtbase path refered by `extra-cmake-modules` is used,
but it is different with qt5.base from buildInputs.

And:

```
$ nix-store -qR /nix/store/*extra-cmake-module*/ | grep qtbase
 /nix/store/52zc0n2m872yjr2zs6janc6v26ggb62l-qtbase-5.5.1
$ nix-build -A qt5.base`, show:
 /nix/store/h11crcgkl89v3pixrdbp65syc3qpz2na-qtbase-5.4.2
```

@ttuegel , how to get the qtbase that ECM using?

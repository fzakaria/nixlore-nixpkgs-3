From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meson does not use compiler from stdenv
Date: Thu, 20 Feb 2020 03:07:42 +0000
Message-ID: <80598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80598
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change https://github.com/NixOS/nixpkgs/commit/284f75a258e0f766b8b5d047c486f11c4c4e102d#r32984674 broke meson using compilers from e.g. `clangStdenv` because it tells meson at every build that it should use the compiler that meson itself was built with.

This makes it impossible to switch the compiler, even

```nix
preConfigure = "CC=clang";
```

does not work.

See https://github.com/NixOS/nixpkgs/pull/35666#commitcomment-32984674

I think we must fix that.

CC @shlevy @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80598

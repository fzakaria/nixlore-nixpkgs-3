From: "JLimperg" <JLimperg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng: taglib: pkg-config dependency taglib_c not found
Date: Mon, 02 Mar 2015 02:10:33 +0000
Message-ID: <6622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6622
X-GitHub-Login: JLimperg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When attempting to install `nixpkgs.haskellngPackages.taglib`, the build fails with the following output:

```
Setup: The pkg-config package taglib_c is required but it could not be found.
```

As far as I can tell, the C/C++ taglib is installed correctly on my system and has pkg-config files in `/nix/store/...-taglib-1.9.1/lib/pkgconfig`.

Possible reason: The pkg-config dependency is called `taglib_c` because `taglib` has two different pkg-config targets. Therefore, the auto-generated derivation seems to set `taglib_c = null`. Curiously, the derivation doesn't show up in Hydra at all from what I can tell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6622

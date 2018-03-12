From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: A derivation to merge multiple outputs
Date: Mon, 12 Mar 2018 21:53:44 +0000
Message-ID: <36883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36883
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some builds (mostly cmake-based) that accept a prefix path to static and shared libraries $prefix/lib and $prefix/include. This becomes a problem when the derivation puts includes and static libraries into separate outputs, so that there is no such common prefix. To work around this, we end up needing to patch the build scripts, which is a burden. I was wondering if there can be a general solution to this. I propose creating a wrapper derivation that would instantiate into a path with symlinks to all outputs:

For example if ```foo``` instantiates to:
```
/nix/store/abcd...-foo/lib/libfoo.so
```
and ```foo.dev``` instantiates to:
```
/nix/store/qwer...-foo/lib/libfoo.a
/nix/store/qwer...-foo/include/foo.h
```
Then proposed ```symlink_combine [foo foo.dev]``` would instantiate to something like:
```
/nix/store/zxcv...-foo/lib/libfoo.so -> /nix/store/abcd...-foo/lib/libfoo.so
/nix/store/zxcv...-foo/lib/libfoo.a -> /nix/store/qwer...-foo/lib/libfoo.a
/nix/store/zxcv...-foo/include/foo.h -> /nix/store/qwer...-foo/include/foo.h
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36883

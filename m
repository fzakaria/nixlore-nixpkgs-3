From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell generic-builder: fix Darwin regression for lmdb
Date: Mon, 17 Feb 2020 03:17:53 +0000
Message-ID: <80191.c586800553@nixpkgs.nixlore.dev>
In-Reply-To: <80191@nixpkgs.nixlore.dev>
References: <80191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80191#issuecomment-586800553
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Oh yeah I think you got it. I think the underlying problem is that the `dynamic-library-dirs` key is essentially processed like this (wherever it's used)
```bash
for d in $dynamic-library-dirs; do
  for f in "$d"/*; do
    if is_valid_dynamic_library "$f"; do
      use_dynamic_library "$f";
    fi
  done
done
```

This means it will catch all files, no matter the extension, even though it *should* always be `.so` on Linux and `.dylib` on macOS. Before https://github.com/NixOS/nixpkgs/commit/8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b, the generic builder would transform
```
# From dependency A
dynamic-library-dirs: alibs1
                      alibs2
# From dependency B
dynamic-library-dirs: blibs1
                      blibs2
```

into

```
# From dependency A
dynamic-library-dirs: link-dir
                      alibs2
# From dependency B
dynamic-library-dirs: link-dir
                      blibs2
```

Where `link-dir` contains all `.dylibs` from `alibs1` and `blibs1`. But after https://github.com/NixOS/nixpkgs/commit/8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b it transforms it into

```
# From dependency A
dynamic-library-dirs: link-dir
# From dependency B
dynamic-library-dirs: link-dir
```

Where now `link-dir` contains all `.dylibs` from `alibs1`, `alibs2`, `blibs1` and `blibs2`.

The problem with this is that all `.so` files (and others) in `alibs2` and `blibs2` are now ignored! (in addition to the ones in `alibs1` and `blibs1` that were ignored before already).

With this said, I think the "correct" way to fix this is to determine what files to link with a `is_valid_dynamic_library`-like function, instead of relying on extensions. E.g. with `otool -hv` as mentioned in https://github.com/NixOS/nixpkgs/issues/80190 to determine whether something is a mach-o library.

However I'd be fine with the fix in this PR too

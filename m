From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Sat, 28 Mar 2020 08:01:43 +0000
Message-ID: <80355.c605411023@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-605411023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Uh, it creates files with huge holes?~  :face_with_head_bandage:
```
[vcunat@aarch64:~]$ du -hs /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/lib/ghc-8.6.5/ghc-8.6.5/libHSghc-*
78M     /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/lib/ghc-8.6.5/ghc-8.6.5/libHSghc-8.6.5.a
56M     /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/lib/ghc-8.6.5/ghc-8.6.5/libHSghc-8.6.5-ghc8.6.5.so
102M    /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/lib/ghc-8.6.5/ghc-8.6.5/libHSghc-8.6.5_p.a

[vcunat@aarch64:~]$ du -hs /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/lib/ghc-8.6.5/ghc-8.6.5/libHSghc-* --apparent-size
215M    /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/lib/ghc-8.6.5/ghc-8.6.5/libHSghc-8.6.5.a
147M    /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/lib/ghc-8.6.5/ghc-8.6.5/libHSghc-8.6.5-ghc8.6.5.so
285M    /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/lib/ghc-8.6.5/ghc-8.6.5/libHSghc-8.6.5_p.a
```

EDIT: I confirmed that the binary tarball is that way already.  The reduced sizes is probably not holes but some ZFS feature (deduplication, compression, I don't know).

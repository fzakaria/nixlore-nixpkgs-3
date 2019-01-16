From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Darwin GSettings support
Date: Wed, 16 Jan 2019 08:30:07 +0000
Message-ID: <54007.c454693658@nixpkgs.nixlore.dev>
In-Reply-To: <54007@nixpkgs.nixlore.dev>
References: <54007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54007#issuecomment-454693658
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both C and ObjC compilers used are

```
clang version 5.0.2 (tags/RELEASE_502/final)
Target: x86_64-apple-darwin17.7.0
Thread model: posix
InstalledDir: /nix/store/frq6nffl9iszwlznlha23jyv2p1rrgc9-clang-5.0.2/bin
```

which causes `CompilerType.CLANG_STANDARD` to be [selected](https://github.com/mesonbuild/meson/blob/0.49.0/mesonbuild/environment.py#L801) for ObjC compiler, causing the `-O1` flag being passed to the linker. C compiler works fine since it [detects](https://github.com/mesonbuild/meson/blob/0.49.0/mesonbuild/environment.py#L671) Darwin with `mesonlib.for_darwin(want_cross, self)`. As a stopgap, we could add the same check for ObjC but in the long term, meson should probably check the linker version.

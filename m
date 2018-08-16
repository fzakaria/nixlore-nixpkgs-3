From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Set absolute sonames
Date: Thu, 16 Aug 2018 17:17:38 +0000
Message-ID: <45105.c413620195@nixpkgs.nixlore.dev>
In-Reply-To: <45105@nixpkgs.nixlore.dev>
References: <45105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45105#issuecomment-413620195
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I presume this breaks `LD_LIBRARY_PATH`?

IIRC at some point I tried a similar thing which instead of making the `DT_SONAME` directly absolute, it would only `patchelf` all `DT_NEEDED` to absolute paths. I think changing `DT_SONAME` itself makes me slightly more nervous given that AFAICT `DT_SONAME` is sometimes used as some sort of 'cookie' (e.g. if you try to load both `/nix/store/foo/libsomething.so` and `/nix/store/bar/libsomething.so`, if the both have the same `DT_SONAME` only one of them will be loaded).

But, that solution breaks `LD_LIBRARY_PATH` just as well. So nowadays I think the easiest way to solve the `O(n^2)` lookup problem would be to cache the contents of directories in RPATH in the dynamic linker.

From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: include pcre.h (KhronosGroup/OpenCOLLADA#570)
Date: Tue, 31 Jul 2018 10:53:50 +0000
Message-ID: <44126.c409179534@nixpkgs.nixlore.dev>
In-Reply-To: <44126@nixpkgs.nixlore.dev>
References: <44126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44126#issuecomment-409179534
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attached patch fails against latest master

```
building '/nix/store/8fpiy3j76r10zs33r7ixp87s3n6d03xa-opencollada-1.6.63.drv'...
unpacking sources
unpacking source archive /nix/store/r1hcnhfaa8yjpxk6np664qypsh1c2aa5-source
source root is source
patching sources
applying patch /nix/store/baqax7h47drcc4iy2dn9kgyklad5pxn1-pcre.patch
patching file COLLADABaseUtils/include/COLLADABUPcreCompiledPattern.h
Hunk #1 FAILED at 3 (different line endings).
Hunk #2 FAILED at 13 (different line endings).
Hunk #3 FAILED at 25 (different line endings).
Hunk #4 FAILED at 36 (different line endings).
4 out of 4 hunks FAILED -- saving rejects to file COLLADABaseUtils/include/COLLADABUPcreCompiledPattern.h.rej
builder for '/nix/store/8fpiy3j76r10zs33r7ixp87s3n6d03xa-opencollada-1.6.63.drv' failed with exit code 1
cannot build derivation '/nix/store/l82m8j90a0wd78z9y0hs6g6sxdgn34rj-blender-2.79b.drv': 1 dependencies couldn't be built
error: build of '/nix/store/l82m8j90a0wd78z9y0hs6g6sxdgn34rj-blender-2.79b.drv' failed
```

Looking at it, there seem to be some superflous whitespace changes in the attached patch. Maybe the merge conflict can be resolved, by just adding the PCRE include?

Could you link the original ticket(s), for reference?

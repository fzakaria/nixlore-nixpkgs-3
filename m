From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-image-viewer: init at 1.2.23
Date: Tue, 11 Sep 2018 13:27:36 +0000
Message-ID: <46463.c420274189@nixpkgs.nixlore.dev>
In-Reply-To: <46463@nixpkgs.nixlore.dev>
References: <46463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46463#issuecomment-420274189
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please have a look at the aarch64 failure.

This compilation error message is:

```
/nix/store/8pr84c6dgljrjafzw3bqqc1246avy52f-freeimage-3.18.0/lib/libfreeimage.so: undefined reference to `png_init_filter_functions_neon'
```

It seems that in the `libpng` package (which is bundled with `freeimage`) `neon` is not available on the platform, but is detected as being available.

I tried to upgrade to `freeimage-1.18.0`, which does not seem to fix this issue, and also does not build on darwin (I do not have a darwin system to test).

All distributions I have looked at unbundle the system libraries (like `png` and others) from `freeimage`. Maybe this is something that the maintainer could look at. 

cc @viric

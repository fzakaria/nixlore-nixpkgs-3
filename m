From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imv fails to build on aarch64 (due to freeimage vendoring libpng)
Date: Tue, 14 Jan 2020 01:34:23 +0000
Message-ID: <77653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77653
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am trying to build `nixpkgs-wayland` for `aarch64-linux`. `imv` is one giving me difficulty. Originally I filed an issue on `imv`: https://github.com/eXeC64/imv/issues/222

But the issue is instead with the libpng inside freeimage:

```/nix/store/mznipnfrls3sdir41xss9jgryhffcic1-binutils-2.31.1/bin/ld: /nix/store/npab969kihgbyzcz9s9k5aqh2m8d4lqx-freeimage-3.18.0/lib/libfreeimage.so: undefined reference to `png_init_filter_functions_neon'```

Basically, libpng applies an incorrect ARM optimization to aarch64 that isn't actually available. From briefly looking at `libpng` in nixpkgs, it seems that we patch with `libpng-apng` patches (and skimming that, it looks like it has a relevant aarch64 patch).

So, my goal is to patch the vendored `libpng` inside FreeImage, similar to how we patch `libpng` itself.

So far I've not had luck. I've tried with both the CRLF and LF patches from the 'apng' project and the regular patch used from the 'libpng-apng' project that is used in nixpkg's libpng. They all fail to apply and some complain about line endings, regardless of if I pipe the patch through dos2unix (or unix2dos) or not.

https://github.com/colemickens/nixpkgs/tree/imv-freeimage

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77653

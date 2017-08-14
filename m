From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noto-fonts-emoji segfaults on compilation
Date: Mon, 14 Aug 2017 12:27:43 +0000
Message-ID: <28259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28259
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While compiling/processing png files, the following error is presented:

```
emoji png/128/emoji_u1f4ab.png build/emoji/emoji_u1f4ab.png
/nix/store/n61x4qvbs0v25v798nmsb1gq5jzpzyvs-pngquant-2.9.1/bin/pngquant --speed 1 --skip-if-larger --force -o "build/quantized_pngs/emoji_u1f4ab.png" "build/emoji/emoji_u1f4ab.png"
optipng -quiet -o7 -clobber -force -out "build/compressed_pngs/emoji_u1f4ab.png" "build/quantized_pngs/emoji_u1f4ab.png"
make: *** [Makefile:178: build/compressed_pngs/emoji_u1f4ab.png] Segmentation fault
builder for ‘/nix/store/gzcppj3nilcxydza6h88rc6h0iw4mgpx-noto-fonts-emoji-git-2016-03-17.drv’ failed with exit code 2
error: build of ‘/nix/store/gzcppj3nilcxydza6h88rc6h0iw4mgpx-noto-fonts-emoji-git-2016-03-17.drv’ failed
```

### Steps to reproduce

Compile `noto-fonts-emoji`.

## Technical details

* System: 17.09pre111447.a7c8f5e419 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.09pre112893.059d722e5c"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28259

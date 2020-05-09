From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dino: allow newer versions of libsignal-protocol-c
Date: Sat, 09 May 2020 19:51:43 +0000
Message-ID: <87283.rc422538613@nixpkgs.nixlore.dev>
In-Reply-To: <87283.rc422458096@nixpkgs.nixlore.dev>
References: <87283@nixpkgs.nixlore.dev> <87283.rc422458096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87283#discussion_r422538613
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -62,6 +62,10 @@ stdenv.mkDerivation rec {
>      librsvg
>    ];
>  
> +  patches = [
> +    ./signal-2.3.3.patch

```nix
patches = [
  (fetchpatch {
    url = "https://github.com/dino/dino/commit/fbd70ceaac5ebbddfa21a580c61165bf5b861303.patch";
    sha256 = "1l13pwal1b11hiky0p1x27acyqzhzii63b99vf89i54zjwir9wm8";
  })
];
```
does not apply:
```
patching file plugins/signal-protocol/CMakeLists.txt
File plugins/signal-protocol/libsignal-protocol-c is not a regular file -- refusing to patch
1 out of 1 hunk ignored -- saving rejects to file plugins/signal-protocol/libsignal-protocol-c.rej
builder for '/nix/store/k45xhlgbksgc5rripx2k4vwagnmjcc4x-dino-0.1.0.drv' failed with exit code 1
error: build of '/nix/store/k45xhlgbksgc5rripx2k4vwagnmjcc4x-dino-0.1.0.drv' failed
```
Is there a way to ignore the part of the patch that changes the submodule commit or to fix this another way?

From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zopfli: split outputs
Date: Wed, 05 Feb 2020 15:35:18 +0000
Message-ID: <79251.c582465740@nixpkgs.nixlore.dev>
In-Reply-To: <79251@nixpkgs.nixlore.dev>
References: <79251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79251#issuecomment-582465740
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently the `lib` of zopfli isn't installed at all.

I'm having trouble reproducing that:
```
edef@vixen ~/s/nixpkgs> tree /nix/store/5wh8m3i7mb9hgwbf810fi7diji35k20j-zopfli-1.0.3-dev /nix/store/96l55cy1b3ry529wms1yzn9xmgisx3ja-zopfli-1.0.3-lib /nix/store/cj8knh33w0mwbaskwmia1x7bbf4giwx0-zopfli-1.0.3
/nix/store/5wh8m3i7mb9hgwbf810fi7diji35k20j-zopfli-1.0.3-dev
├── include
│   ├── zopfli.h
│   └── zopflipng_lib.h
├── lib
│   └── cmake
│       └── Zopfli
│           ├── ZopfliConfig.cmake
│           ├── ZopfliConfig-release.cmake
│           └── ZopfliConfigVersion.cmake
└── nix-support
    └── propagated-build-inputs
/nix/store/96l55cy1b3ry529wms1yzn9xmgisx3ja-zopfli-1.0.3-lib
└── lib
    ├── libzopflipng.so -> libzopflipng.so.1
    ├── libzopflipng.so.1 -> libzopflipng.so.1.0.3
    ├── libzopflipng.so.1.0.3
    ├── libzopfli.so -> libzopfli.so.1
    ├── libzopfli.so.1 -> libzopfli.so.1.0.3
    └── libzopfli.so.1.0.3
/nix/store/cj8knh33w0mwbaskwmia1x7bbf4giwx0-zopfli-1.0.3
├── bin
│   ├── zopfli
│   └── zopflipng
└── share
    └── doc
        └── zopfli
            ├── README
            └── README.zopflipng
```

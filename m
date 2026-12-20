From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libass: enable libunibreak
Date: Sun, 20 Dec 2026 13:21:56 +0000
Message-ID: <600841.rc4993142201@nixpkgs.nixlore.dev>
In-Reply-To: <600841.patch.b07ca81af279@nixpkgs.nixlore.dev>
References: <600841@nixpkgs.nixlore.dev> <600841.patch.b07ca81af279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600841#discussion_r4993142201
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220132156.7CQSUSFDng3CRDXEm081NLFYzGkO-kbjNFrkjhz3x9Q@z>

> diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
> @@ -44,20 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
>      freetype
>      fribidi
>      harfbuzz
> +    libunibreak
>    ]
>    ++ lib.optional fontconfigSupport fontconfig;

`libunibreak` is added to `buildInputs` unconditionally, so `libunibreakSupport = false` only passes `--disable-libunibreak`, the package still builds against libunibreak and rebuilds whenever it changes. Could you make it conditional, the same way `fontconfig` is handled?

```suggestion
  ]
  ++ lib.optional libunibreakSupport libunibreak
  ++ lib.optional fontconfigSupport fontconfig;
```

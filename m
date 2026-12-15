From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Tue, 15 Dec 2026 22:18:42 +0000
Message-ID: <601905.rc4937708288@nixpkgs.nixlore.dev>
In-Reply-To: <601905.rc4937058560@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.rc4937058560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4937708288
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215221842.Y_iFg_-4uTJuEnfwRcdw3rNqqocosNVvUE0s4IlWnbw@z>

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -86,19 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    libuuid
> +    util-linuxMinimal
>      zstd
>      zlib
> -    attr
> -    udev
> -  ]
> -  ++ lib.optional fuseSupport fuse3;

A pure-Rust implementation from the `fuser` crate is used since https://github.com/koverstreet/bcachefs-tools/commit/151acd95183a6145d8791018a79f8cc846d9ed5b. The changelog also confirms this: "The tools no longer depend on libuuid, libaio, libunwind, libudev, libfuse3, libkeyutils, libsodium or Python."

I've just tested the FUSE functionality and realized that it works but prints a warning:
```
warning: couldn't give the fuse daemon a systemd scope of its own (libsystemd.so.0 not found); it will exit with whatever scope ran the mount
```

I'm going to try adding a substitute of libsystemd.so.0 by its full path. Also, I just saw [this issue](https://github.com/NixOS/nixpkgs/issues/568707) that wants package not to use `systemdMinimal` so I'm going to change it to `systemd`.

EDIT: done.

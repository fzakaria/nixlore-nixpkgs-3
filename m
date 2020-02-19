From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Wed, 19 Feb 2020 03:55:05 +0000
Message-ID: <79793.c588022723@nixpkgs.nixlore.dev>
In-Reply-To: <79793@nixpkgs.nixlore.dev>
References: <79793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79793#issuecomment-588022723
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the issue that was causing to the `xz` build to fail. The `unpack-bootstrap-tools.sh` script was patching a Nix store path in the `libc.so` and `libpthread.so` linker scripts. On 32-bit ARM, `libpthread.so` is no longer a linker script but a shared library, so this corrupted the file.

AFAICT, the linker scripts no longer contain any Nix store paths on any platform, so I just removed the patching commands.

I also created #80497, which will allow Hydra to build working bootstrap tarballs for ARM.

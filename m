From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cffi under virtualenv fails to compile
Date: Wed, 25 Sep 2019 02:22:49 +0000
Message-ID: <11330.c534822325@nixpkgs.nixlore.dev>
In-Reply-To: <11330@nixpkgs.nixlore.dev>
References: <11330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11330#issuecomment-534822325
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Could you please reopen? I just reproduced what @chrissound reported.

To reproduce: `dir="$(mktemp -d)" && python -m venv "$dir" && . "${dir}/bin/activate"; pip install bcrypt` (`;` after the activation is necessary because of [another issue](https://github.com/NixOS/nixpkgs/issues/69396)) – this set of commands fails with "ffi.h: No such file or directory" after installing libffi normally, but does not fail after running `nix-shell -p libffi`.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03pre193781.d484f2b7fc0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(username): `""`
 - channels(root): `"nixos-20.03pre193781.d484f2b7fc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

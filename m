From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pycdio fails to build with due to missing swig?
Date: Tue, 02 Apr 2019 15:35:21 +0000
Message-ID: <58809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58809
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure what is going on here as pycdio does list stdenv.swig in buildInputs...
```
swigging swig/pycdio.i to swig/pycdio_wrap.c
swig -python -outdir /build/pycdio-2.0.0 -o swig/pycdio_wrap.c swig/pycdio.i
unable to execute 'swig': No such file or directory
error: command 'swig' failed with exit status 1
builder for '/nix/store/vwlqs9b0whrh8v9zm5ryrqwrm9zid01x-python2.7-pycdio-2.0.0.drv' failed with exit code 1
```

### Steps to reproduce

`nix-env -iA nixos.pycdio`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.30, NixOS, 19.09pre173349.07b42ccf2de (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre173349.07b42ccf2de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58809

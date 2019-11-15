From: "phdoerfler" <phdoerfler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: p4merge.bin: error while loading shared libraries: libssl.so.1.0.0: cannot open shared object file: No such file or directory
Date: Fri, 15 Nov 2019 12:55:20 +0000
Message-ID: <73456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73456
X-GitHub-Login: phdoerfler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

p4merge is unable to start due to missing library.

### Steps to reproduce

```
$ nix-env -i p4v
$ p4merge
```

results in:

```
/nix/store/ncg8s6hk1r0drb1lx55s1p40a4lz6bv5-p4v-2017.3.1601999/bin/p4merge.bin: error while loading shared libraries: libssl.so.1.0.0: cannot open shared object file: No such file or directory
```

## Technical details

```
$ nix run nixpkgs.nix-info -c nix-info -m
- system: `"x86_64-linux"`
- host os: `Linux 4.19.82, NixOS, 19.09.1125.d628521d0b7 (Loris)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3`                                                                                                                                                                   - channels(philipp): `""`
- channels(root): `"nixos-19.09.1125.d628521d0b7"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73456

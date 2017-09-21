From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.ParamsValidate / perl-Params-Validate-1.24: broken on i686
Date: Thu, 21 Sep 2017 11:24:43 +0000
Message-ID: <29637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29637
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

build of perlPackages.ParamsValidate on 17.09 or unstable fails on i686-linux.

### Steps to reproduce

```
$ nix-build /nix/var/nix/profiles/per-user/fd/channels/nixos-unstable -A perlPackages.ParamsValidate --argstr system i686-linux
[...]
ld -shared -O2 -L/nix/store/a0q4l59dh4sapqf7z6zhmwbvagjsggx0-glibc-2.25-49/lib -fstack-protector-strong -o blib/arch/auto/Params/Validate/XS/XS.so lib/Params/Validate/XS.o
lib/Params/Validate/XS.o: In function `normalize_hash_keys':
XS.c:(.text+0x175e): undefined reference to `__stack_chk_fail_local'
lib/Params/Validate/XS.o: In function `validate_isa':
XS.c:(.text+0x20b6): undefined reference to `__stack_chk_fail_local'
lib/Params/Validate/XS.o: In function `validate_one_param':
XS.c:(.text+0x440e): undefined reference to `__stack_chk_fail_local'
lib/Params/Validate/XS.o: In function `validate_pos':
XS.c:(.text+0x53e6): undefined reference to `__stack_chk_fail_local'
lib/Params/Validate/XS.o: In function `validate':
XS.c:(.text+0x7b13): undefined reference to `__stack_chk_fail_local'
/nix/store/izafr8czlyijqjvv83s41qpdw1pq3vci-binutils-2.28.1/bin/ld: blib/arch/auto/Params/Validate/XS/XS.so: hidden symbol `__stack_chk_fail_local' isn't defined
/nix/store/izafr8czlyijqjvv83s41qpdw1pq3vci-binutils-2.28.1/bin/ld: final link failed: Bad value

```

## Technical details

* System: 18.03pre115705.c8e7aab0c8 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre115705.c8e7aab0c8
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29637

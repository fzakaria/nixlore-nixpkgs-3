From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: enable structuredAttrs
Date: Sun, 27 Dec 2026 23:46:45 +0000
Message-ID: <607807.rc5069131953@nixpkgs.nixlore.dev>
In-Reply-To: <607807.rc5068920463@nixpkgs.nixlore.dev>
References: <607807@nixpkgs.nixlore.dev> <607807.rc5068920463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607807#discussion_r5069131953
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227234645.JT5AJPaYDvUGwCLV7eKpJUHPI8UC4QhwKOUrojvBjkI@z>

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix

I do see a difference in the logs (line breaks and comments mine):

Before:
```
build flags: -j10 SHELL=/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash
  SUBSYSTEMS=xen tools docs 
  PREFIX=\$\(out\) 
  BASH_COMPLETION_DIR=\$\(PREFIX\)/share/bash-completion/completions 
  XEN_WHOAMI=xen 
  XEN_DOMAIN=nixos 
  GIT=/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/false 
  GET=/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/false
  EFI_VENDOR=nixos
  INSTALL_EFI_STRIP=1
  LD=/nix/store/7gwkvpy7d7f43ca02d1zzh759n715xf3-binutils-2.46.1/bin/ld xen tools docs
```

After:
```
build flags: -j10 SHELL=/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash
  SUBSYSTEMS=xen\ tools\ docs # different
  PREFIX=\$\(out\)
  BASH_COMPLETION_DIR=\$\(PREFIX\)/share/bash-completion/completions
  XEN_WHOAMI=xen
  XEN_DOMAIN=nixos
  GIT=/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/false
  WGET=/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/false
  EFI_VENDOR=nixos
  INSTALL_EFI_STRIP=1
  LD=/nix/store/7gwkvpy7d7f43ca02d1zzh759n715xf3-binutils-2.46.1/bin/ld xen tools docs # same
```

But it's related to `SUBSYSTEMS`, not `LD`. Regarding the subsystems, in both cases I see it followed by

```
make -C xen install
make -C tools/include install
make -C docs install
```
so it doesn't seem to matter?

Edit: currently running diffoscope

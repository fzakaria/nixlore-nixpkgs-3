From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 31 Dec 2017 09:26:23 +0000
Message-ID: <33057.c354593878@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-354593878
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I started implementing the thing from my previous post, but it turns out that

> Unfortunately this cripples filtering in `nix-env -qa`, because `nix-env` touches neither of the two attributes by default.

is incorrect for the current `nix-env`:

```
$ HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-env -f ./default.nix -qas --description --argstr system x86_64-linux | grep xen
---  hunspell-dict-eu-es-xuxen-5-2015.11.10                                        Basque (Xuxen 5)
---  qemu-xen-host-cpu-only-2.11.0                                                 A generic and open source machine emulator and virtualizer
---  qemu-xen-host-cpu-only-2.11.0                                                 A generic and open source machine emulator and virtualizer
---  qemu-xen-host-cpu-only-2.11.0                                                 A generic and open source machine emulator and virtualizer
---  qemu-xen-host-cpu-only-2.11.0                                                 A generic and open source machine emulator and virtualizer
---  xen-4.5.5                                                                     Xen hypervisor and related components (vanilla)
---  xen-4.5.5                                                                     Xen hypervisor and related components (light)
---  xen-4.5.5                                                                     Xen hypervisor and related components (slim)
---  xen-4.8.2                                                                     Xen hypervisor and related components (light)
---  xen-4.8.2                                                                     Xen hypervisor and related components (slim)
---  xen-4.8.2                                                                     Xen hypervisor and related components (vanilla)

$ HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-env -f ./default.nix -qas --description --argstr system aarch64-linux | grep xen
---  hunspell-dict-eu-es-xuxen-5-2015.11.10                                        Basque (Xuxen 5)
```

This patchset is perfect. Lets merge.

From: "adamtulinius" <adamtulinius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipxe build failures on 19.03
Date: Wed, 13 Mar 2019 13:07:47 +0000
Message-ID: <57581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57581
X-GitHub-Login: adamtulinius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We use ipxe based on clever's setup (https://github.com/cleverca22/nixos-configs/blob/master/netboot_server.nix) like this:

```
  ipxe' = pkgs.ipxe.overrideDerivation (drv: {
    installPhase = ''
      ${drv.installPhase}
      make $makeFlags bin-x86_64-efi/ipxe.efi bin-i386-efi/ipxe.efi
      cp -v bin-x86_64-efi/ipxe.efi $out/x86_64-ipxe.efi
    '';
  });
```

This causes the following build failure on 19.03:
```
  [HOSTCC] util/elf2efi64
  [VERSION] bin-x86_64-efi/version.ipxe.efi.o
  [LD] bin-x86_64-efi/ipxe.efi.tmp
  [FINISH] bin-x86_64-efi/ipxe.efi
Unrecognised relocation type 4
make[1]: *** [Makefile.efi:26: bin-x86_64-efi/ipxe.efi] Error 1
rm bin-x86_64-efi/version.ipxe.efi.o
make: *** [Makefile.housekeeping:259: bin-x86_64-efi/ipxe.efi] Error 2
builder for '/nix/store/y1nv3mpmmfm0wmxhwdxazdmf7g2l5wfh-ipxe-20180220-47849be.drv' failed with exit code 2
cannot build derivation '/nix/store/x28j6ym3dj9jy217wrg0vln93xr0v6xa-morph.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x28j6ym3dj9jy217wrg0vln93xr0v6xa-morph.drv' failed
Error while running `nix build ...`: See above.ERROR: Job failed: exit status 1
```

Googling around for "Unrecognised relocation type 4" and ipxe returns https://bugzilla.opensuse.org/show_bug.cgi?id=1105510, indicating it's fixed upstream (it is, I have a PR coming).


### Steps to reproduce

See the override above

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.1, NixOS, 19.03.git.5f3be9b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - channels(atu): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57581

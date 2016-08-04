From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot rebuild system: missing openssl.cnf path
Date: Thu, 04 Aug 2016 18:55:55 +0000
Message-ID: <17515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17515
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When updating from `nixos-16.0.3` to `nixos-unstable`, `nixos-rebuild` fails when building `extra-utils.drv` due to a missing path to `/nix/store/<hash>-openssl-1.0.2h-dev/etc/ssl/openssl.cnf`.
### Steps to reproduce
```
# nix-channel --add https://nixos.org/channels/nixos-unstable nixos
# nix-channel --update
# nixos-rebuild test --upgrade
```
Relevant-seeming output:
```
'/nix/store/vbpsaswg2lh7yprk3cfcv84s8wrc4lk1-cryptsetup-1.7.0/bin/cryptsetup' -> '/nix/store/1x28rpzy8cwqghrxcwfnq53i9h4j8f4w-extra-utils/bin/cryptsetup'
'/nix/store/7ks6s53x5ncc6h9i1i74s83w5a7s7ykv-ykpers-1.17.2/bin/ykchalresp' -> '/nix/store/1x28rpzy8cwqghrxcwfnq53i9h4j8f4w-extra-utils/bin/ykchalresp'
'/nix/store/7ks6s53x5ncc6h9i1i74s83w5a7s7ykv-ykpers-1.17.2/bin/ykinfo' -> '/nix/store/1x28rpzy8cwqghrxcwfnq53i9h4j8f4w-extra-utils/bin/ykinfo'
'/nix/store/ssm7ncg201c40dqb970v9g3zz10yblvd-openssl-1.0.2h-bin/bin/openssl' -> '/nix/store/1x28rpzy8cwqghrxcwfnq53i9h4j8f4w-extra-utils/bin/openssl'
'pbkdf2-sha512' -> '/nix/store/1x28rpzy8cwqghrxcwfnq53i9h4j8f4w-extra-utils/bin/pbkdf2-sha512'
cp: cannot stat '/nix/store/1vfgnsbqyrb4146q8j0y5wwsls3rsw0n-openssl-1.0.2h-dev/etc/ssl/openssl.cnf': No such file or directory
builder for ‘/nix/store/gzzkx924vmd8mxy109n97j2h3l0dw0g0-extra-utils.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/7qhy0vgylhiyyrva3i2qbngx96nbhwj4-udev-rules.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mv7shag33zmdzikdhb0g16yhpar0kyx1-stage-1-init.sh.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/db427nkcjp21j5428z0idl8jgjmba31k-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0vgbaiz6mb4khkgl9d4nd242vcxwmgcm-nixos-system-thinktad-16.09pre87916.8983df7.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0vgbaiz6mb4khkgl9d4nd242vcxwmgcm-nixos-system-thinktad-16.09pre87916.8983df7.drv’ failed
```
## Technical details
- System: NixOS: `16.03`
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: `16.09pre87916.8983df7`
- I have `boot.initrd.luks.yubikeySupport` enabled with all standard options.
- The directory `/nix/store/1vfgnsbqyrb4146q8j0y5wwsls3rsw0n-openssl-1.0.2h-dev/etc/` does not exist on this system.
- [log.txt](https://github.com/NixOS/nixpkgs/files/402388/log.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17515

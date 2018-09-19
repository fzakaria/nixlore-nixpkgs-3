From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM Autologin issues after update
Date: Wed, 19 Sep 2018 19:45:37 +0000
Message-ID: <46912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46912
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After updating from 5d18f66ddd4 to 218ce4de508 I encountered the following issues, all traced back to the option `services.xserver.displayManager.sddm.autoLogin.enable`.

* XDG_RUNTIME_DIR was not set.
* `poweroff` and `reboot` stopped working.
* gpg-agent wouldn't cache my key, and kept asking for the passphrase over and over.

Setting the above option to `false` seems to work as a workaround, pointing at a pam/logind issue or a problem in SDDM itself.

See #46828, #46827, #46826, and https://github.com/NixOS/nixpkgs/issues/46826#issuecomment-422924859

### Steps to reproduce
Rebuild on 218ce4de508, set `services.xserver.displayManager.sddm.autoLogin.enable = true`, reboot. Then try `echo $XDG_RUNTIME_DIR`, it should be empty. Or try `reboot` or `poweroff`, which should give you an error about logind.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.7, NixOS, 19.03.git.ad755cc (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-19.03pre152634.218ce4de508"`
 - channels(chris): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46912

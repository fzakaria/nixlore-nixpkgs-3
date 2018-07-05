From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: powerManagement.powertop.enable breaks Bumblebee
Date: Thu, 05 Jul 2018 12:34:53 +0000
Message-ID: <43067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43067
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If my `/etc/nixos/configuration.nix` contains the line

    powerManagement.powertop.enable = true; # run powertop --auto-tune on startup

bumblebee breaks: `optirun PROGRAM` complains it can activate the discrete card.

I think it's worth noting that the error is not recoverable without rebooting.  Running `sudo powertop` and manually putting all tunables to Bad doesn't help, neither does rebuilding with the option removed.  I assume this indicates the root problem occurs during boot.   

### Steps to reproduce

 1. Add `powerManagement.powertop.enable = true;` to `configuration.nix` with Bumblebee enabled.
 2. Rebuild,
 3. Reboot
 2. Try to run an app on the discrete card with `optirun PROGRAM`

## Technical details

Laptop is a XPS9560

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.3, NixOS, 18.09pre144959.be1461fc0ab (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(thblt): `""`
 - channels(root): `"nixos-18.09pre144959.be1461fc0ab"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43067

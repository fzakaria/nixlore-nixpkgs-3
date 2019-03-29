From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot change system date
Date: Fri, 29 Mar 2019 20:36:33 +0000
Message-ID: <58555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58555
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I wish to change the system date to prepare an webapp for daylight savings.
I don't think this is possible.

### Steps to reproduce

```bash
#( 03/29/19@ 9:32 )( jappie@portable-jappie-nixos ):~
   sudo timedatectl set-time '2019-04-01'
[sudo] wachtwoord voor jappie: 
Failed to set time: Automatic time synchronization is enabled
#( 03/29/19@ 9:32 )( jappie@portable-jappie-nixos ):~
   sudo timedatectl set-ntp false
Failed to set ntp: Changing system settings via systemd is not supported on NixOS.

```
I expect to be able to disable ntp so that I can change the system date.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.103, NixOS, 18.09.2253.753f58d9a42 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2266.aabc61049c0, nixos-18.09-18.09.2266.aabc61049c0"`
 - channels(jappie): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58555

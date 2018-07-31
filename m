From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BroadBand (Service prvider) info not available from network manager (modem/lte/gsm)
Date: Tue, 31 Jul 2018 07:55:08 +0000
Message-ID: <44253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44253
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot change APN in Network Manager

### Steps to reproduce

When I open Network Manager (from try) -> Edit Connection -> Select GSM connection -> Broadband connection tab -> API (field) -> Change (button) nothing happens.

In modem manager logs nothing happens.
In network manager logs:
```
Jul 31 07:46:40 zeppelin xsession[4274]: ** (nm-connection-editor:21957): WARNING **: 09:46:40.673: Cannot create mobile providers database: Could not read '/nix/store/fdpin1j7fffgpa06x30gkybqawk2hdk2-network-manager-applet-1.8.10/share/mobile-broadband-provider-info/serviceproviders.xml': No such file or directory
```
However serviceproviders.xml is in ``/nix/store/kv6r8h89ph0vmnjzbhfdxpn8p11g934m-mobile-broadband-provider-info-20151214/share/mobile-broadband-provider-info/serviceproviders.xml``
Looks like path to that file is not bound properly.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d"`
 - channels(spinus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44253

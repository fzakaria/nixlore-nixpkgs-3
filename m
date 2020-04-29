From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move nss modules into NixOS modules
Date: Wed, 29 Apr 2020 20:01:38 +0000
Message-ID: <86350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86350
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since #85998 was merged, every NixOS module can add own modules into nsswitch.
This allows moving the items into their corresponding modules and clean up the nsswitch module.
edddc7c82a848f1b1f23344a338b5d56b38178c0 demonstrates this with sss.

Modules which are still mentioned in [nsswitch.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/nsswitch.nix):
- [x] systemd (mymachines resolve myhostname systemd) @andir @edolstra  @flokli #86940
- [x] avahi (mdns_minimal mdns) @WilliButz @ljani #87016
- [x] googleOsLogin (cache_oslogin oslogin) @flokli @aanderse #86409
- [x] ldap (ldap) @aanderse @flokli #87016
- [x] nsswins (nsswins) @bjornfor @Izorkin #87016

cc @ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86350

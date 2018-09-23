From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd 239 and nspawn containers break on upgrade to 18.09
Date: Sun, 23 Sep 2018 21:43:33 +0000
Message-ID: <47253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47253
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With systemd 239, running containers containing older systemd versions broke: https://github.com/systemd/systemd/issues/9563 , with fix available here: https://github.com/systemd/systemd/pull/10104

Currently, upgrading from `nixos-18.03` to `nixos-18.09` (and systemd 237 to 239) won't boot up containers with an older systemd again.
We should evaluate backporting above patch to `release-18.09`, to prevent breakage.

### Steps to reproduce

With NixOS, this can be reproduced like this:
```
systemd.targets."machines.target".requiredBy = ["default.target"];
systemd.nspawn."foo" = {
  enable = true;
  wantedBy = [ "machines.target" ];
};
```
Extract a debian stretch bootstrap to `/var/lib/machines/foo`, try to start it.

/cc @vcunat @samueldr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47253

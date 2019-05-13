From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unifi frequently gives errors on `nixos-rebuild switch`
Date: Mon, 13 May 2019 04:24:57 +0000
Message-ID: <61424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61424
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When running a `nixos-rebuild switch` that updates the unifi controller service, I frequently get errors during the process that look like

```
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, sys-kernel-debug.mount, var-lib-unifi-bin.mount, var-lib-unifi-data.mount, var-lib-unifi-dl.mount, var-lib-unifi-lib.mount                                               
var-lib-unifi-lib.mount is not active, cannot reload.
var-lib-unifi-dl.mount is not active, cannot reload.
var-lib-unifi-data.mount is not active, cannot reload.
var-lib-unifi-bin.mount is not active, cannot reload.
restarting the following units: dhcpcd.service, sshd.service, systemd-journald.service                                                 
```

These errors appear to be harmless as the new unifi controller seems to be running just fine, but it means I get a warning about errors when switching to the new configuration and it's rather irritating. I'm also mildly concerned that this is indicative of a problem of some sort.

### Steps to reproduce

I get this frequently when updating unifi, but I feel like I've updated it at least once without getting these errors (but I can't be certain). My configuration looks like

```nix
{
  config = {
    services.unifi = {
      enable = true;
      unifiPackage = pkgs.unifiStable;
      openPorts = true;
    };
  };
}
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.97, NixOS, 19.03.172582.7ab08db51ad (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172582.7ab08db51ad, nixos-unstable-19.09pre177262.fc48e74127c"`                                       
 - channels(lily): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61424

From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsmasq service does not check errors in custom configuration (extraConfig)
Date: Tue, 29 May 2018 21:02:51 +0000
Message-ID: <41225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41225
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If `services.dnsmasq.extraConfig` has errors, these are not checked by the systemd unit before starting, making debugging difficult.

### Steps to reproduce

1. Configure dnsmasq wrongly

```nix
services.dnsmasq.enable = true;
services.dnsmasq.extraConfig = "this-is-wrong";
```

2. Run `nixos-rebuild test`
3. The systemd `dnsmasq.service` will fail without useful information

###  Possible solution

Make so that the `preStart` attribute in `dnsmasq.nix`  tests against `dnsmasqConf`

https://github.com/NixOS/nixpkgs/blob/fdb5ba4cdf9f61e3cba204cbb5b1f81e49231958/nixos/modules/services/networking/dnsmasq.nix#L10

```nix
"dnsmasq --test -C ${dnsmasqConf}"
```
Note that by running the command manually like `/nix/store/.../bin/dnsmasq --test -C /nix/store/.../dnsmasq.conf` I was able to nail down the configuration errors quite easily.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.43, NixOS, 18.03.132507.5f2da7f837e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.03.132507.5f2da7f837e"`
 - channels(user): `"nixpkgs-18.03.132448.33682d9af4c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41225

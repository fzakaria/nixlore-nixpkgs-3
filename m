From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install taskserver on aarch64-linux (raspberry pi 3)
Date: Sat, 09 Jun 2018 22:26:11 +0000
Message-ID: <41771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41771
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I try to activate taskserver in my `configuration.nix`:
```
 services.taskserver = {
    enable = true;
    fqdn = config.networking.hostName;
    listenHost = config.networking.hostName;
    organisations.myorga.users = [ "myname" ];
  };
```
And run `sudo nixos-rebuild switch`, I get the following error:

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/v4cmglhgxxwvpq2754ylr58ncbbyphf0-nixos-taskserver.drv
  /nix/store/1kvkcj4h4wj43iivqyfgxqbrkgl6makv-system-path.drv
  /nix/store/2jbbbzs18j821xq4q29s02mw21pypf12-unit-systemd-fsck-.service.drv
  /nix/store/5jr4ck6p1rb5vjrgyliyv5pv8jngydmc-unit-polkit.service.drv
  /nix/store/6nj1mmfzraakx9zrkrq5zwnmkhrczliz-dbus-1.drv
  /nix/store/rjihgcp7xw1fc6qphbqq8znrgdjc8bga-unit-dbus.service.drv
  /nix/store/6147krm7gina3agqgmfdi3wd95kqqb39-user-units.drv
  /nix/store/l21s780c8zl0d2x7ky7356hhl3a9d1yl-unit-script.drv
  /nix/store/cbszk61vvkn8gqmcivl456jw318jd1a8-unit-taskserver.service.drv
  /nix/store/jqx022qsrjydmzyfmq3sxgsjxg2p9sp7-system-units.drv
  /nix/store/illppk7sr0793r37nn10jfy26vmdi52j-etc.drv
  /nix/store/fcp8s45s71xn70skdx2n7mjca793i590-nixos-system-neptun-18.03.132644.158525da9f5.drv
building '/nix/store/v4cmglhgxxwvpq2754ylr58ncbbyphf0-nixos-taskserver.drv'...
unpacking sources
unpacking source archive /nix/store/iz3r6gvj72ikq77x40a6m21fj8mkdd2w-nixos-taskserver-src
source root is nixos-taskserver-src
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file nixos-taskserver-src/setup.py
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
building
/nix/store/pkbq0wyqx5dz9hmjp6qk6j1191wmiqli-stdenv/setup: line 1224: 12792 Segmentation fault      /nix/store/q6545i0y8mpq32am94n4c53hmmzgj86z-python-2.7.15/bin/python2.7 nix_run_setup bdist_wheel
builder for '/nix/store/v4cmglhgxxwvpq2754ylr58ncbbyphf0-nixos-taskserver.drv' failed with exit code 139
cannot build derivation '/nix/store/1kvkcj4h4wj43iivqyfgxqbrkgl6makv-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l21s780c8zl0d2x7ky7356hhl3a9d1yl-unit-script.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fcp8s45s71xn70skdx2n7mjca793i590-nixos-system-neptun-18.03.132644.158525da9f5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fcp8s45s71xn70skdx2n7mjca793i590-nixos-system-neptun-18.03.132644.158525da9f5.drv' failed
```

I'm not sure how to approach such an error. Any help is appreciated.

## Technical details
Raspberry Pi 3
```
 - system: `"aarch64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.132644.158525da9f5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132644.158525da9f5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41771

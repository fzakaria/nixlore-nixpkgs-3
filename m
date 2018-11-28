From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ModemManager.service fails to start on nixos-unstable
Date: Wed, 28 Nov 2018 20:48:14 +0000
Message-ID: <51187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51187
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Service errors out with `ModemManager.service: Service lacks both ExecStart= and ExecStop= setting. Refusing.`

### Steps to reproduce

```sh
sudo nixos-container create reprod --config '
    environment.systemPackages = [ pkgs.modemmanager ]; 
    systemd.services.ModemManager.enable = true;
';
sudo nixos-container start reprod
sudo nixos-container root-login reprod
...
[root@reprod:~]# systemctl status ModemManager
```

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0, nixos-stable-18.03.133370.263f7b78d6f, nixos-unstable-19.03pre159472.80738ed9dc0"`
 - channels(noneucat): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51187

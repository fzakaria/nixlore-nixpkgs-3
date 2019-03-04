From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: initrd ipv6 support broken in 19.03
Date: Mon, 04 Mar 2019 13:48:02 +0000
Message-ID: <56822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56822
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On 19.03 IPv6 addresses cannot be configured within initrd, this is a regression from 18.09. The reponse from `ip addr add` is 

> Operation not supported

### Steps to reproduce

Add `"ipv6"` to `boot.inird.availableKernelModules`.

Enable initrd networking and configure IPv6 addresses in `postCommands`.

```nix
{
  boot.initrd = {
    network = {
      enable = true;
      postCommands = "
        ${pkgs.iproute}/bin/ip addr add 2001:db8::1/64 dev eth0
        ${pkgs.iproute}/bin/ip route add default via fe80::1 dev eth0
      ";
    };
  };
}
```


## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.104, NixOS, 19.03.git.dcb55ff (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.170684.07e2b59812d, nixos-unstable-19.09pre170705.1233c8d9e9b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56822

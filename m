From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-containers: dhcpcd not present even when explicity enabled in config
Date: Mon, 14 Oct 2019 11:58:15 +0000
Message-ID: <71119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71119
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The following container definition produces a container that does not have a running instance of `dhcpcd`:

```nix
containers.test = {
  autoStart = true;
  privateNetwork = true;
  config = {config, pkgs, ...}: {
    networking.dhcpcd.enable = true;
  }
};
```

**To Reproduce**

1. build the container shown above
2. login to the container (`nixos-container root-login test`)
3. check the status of the `dhcpcd` service (`systemctl status dhcpcd`)

**Expected behavior**

3. `dhcpcd` is running

**Additional context**

output from the container:

```
❯ sudo nixos-container root-login test

[root@test:~]# systemctl status dhcpcd
Unit dhcpcd.service could not be found.

[root@test:~]# ps aux | grep dhcp
root       409  0.0  0.0 128996  2316 pts/1    S+   11:53   0:00 grep dhcp
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.78, NixOS, 20.03.git.b943338ea58 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(me): `""`
 - channels(root): `"nixos-19.03pre169895.fa82ebccf66"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
module:
- virtualisation/containers.nix 
- services/networking/dhcpcd.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71119

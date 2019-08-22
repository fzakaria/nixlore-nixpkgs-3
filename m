From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Services depending on `keys.target` can cause hanging boots on NixOS containers
Date: Thu, 22 Aug 2019 16:20:38 +0000
Message-ID: <67265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67265
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When starting an [imperative NixOS container](https://nixos.org/nixos/manual/index.html#sec-imperative-containers) which is deployed using the [`container` backend](https://nixos.org/nixops/manual/#opt-deployment.container.host) from NixOps with several secrets uploaded using the [`deployment.keys`](https://nixos.org/nixops/manual/#idm140737322342384) module and a `dovecot2` unit from [`services.dovecot`](https://nixos.org/nixos/options.html#dovecot2) installed, the boot times out and causes the container to fail as it's waiting for an infinite amount of time for [`keys.target`](https://github.com/NixOS/nixpkgs/blob/b67b08518eb09571e838707e3ffad2b597d027a1/nixos/modules/system/boot/systemd.nix#L883-L886) (which is a systemd-target that indicates whether all keys from NixOps were successfully uploaded).

This happens because several modules from nixpkgs (including dovecot) wait for [`keys.target`](https://github.com/NixOS/nixpkgs/blob/b67b08518eb09571e838707e3ffad2b597d027a1/nixos/modules/system/boot/systemd.nix#L883-L886) by default, but are wanted by `multi-user.target` which causes the system to wait until the unit is started up (which is supposed to happen `keys.target` is reached).

The problem with NixOS containers is that they don't have a proper uplink until the `container@name.service` is completely started when using scripted networking as the `ve-<name>` interface on the host side is configured after the container is started up: https://github.com/NixOS/nixpkgs/blob/578d712af46c7569f6c7c02a0a7a1ca51a6b6d89/nixos/modules/virtualisation/containers.nix#L178-L235

With the container being unreachable until start-up is done, it's impossible to send keys on an unattended reboot to containers to ensure that `keys.target` is properly reached (which makes the system wait for `dovecot2.service` as it currently depends on `keys.target`). The timeout of `dovecot2` keeps the container from properly starting up.

In my case the issue wouldn't exist if `dovecot2.service` didn't depend on `keys.target` as I only deploy secrets for `services.borgbackup` currently, so it's completely unnecessary for `dovecot2.service` to wait for that target.

My current workaround looks like this:
``` nix
{ lib, ... }: {
  systemd.services.dovecot2 = {
    wants = lib.mkForce [ ];
    after = lib.mkForce [ "network.target" ];
  };
}
```
**To Reproduce**
Steps to reproduce the behavior:
1. Deploy a container with `deployment.targetEnv = "container";`
2. Deploy several secrets with `deployment.keys` and a dovecot instance using `services.dovecot`
3. Try to reboot the container

**Expected behavior**

I originally expected that no service would wait for the keys on its own without explicitly configuring it to do so as the nixops manual recommends to use the `<key-name>-key.service` units and recommends to explicitly add those to the units in question.

However one might argue as well that the actual issue is the broken uplink for NixOS containers at boot, so I'd like to gather some opinions before filing a patch :)

**Maintainer information**:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - systemd
  - services.dovecot
  - services.httpd
  - services.nsd
  - services.strongswan
  - services.strongswan-swanctl
```
----

CCing @edolstra @hrdinka (for dovecot2) and @lheckemann (as we talked about this earlier that day)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67265

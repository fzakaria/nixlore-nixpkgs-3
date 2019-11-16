From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-networkd's DHCPServer does not start a DHCP server.
Date: Sat, 16 Nov 2019 14:35:26 +0000
Message-ID: <73504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73504
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Summary

In master and 19.09, `systemd-networkd` with `DHCPServer=yes` does not result in DHCP being served.

#### Steps to reproduce

https://github.com/NixOS/nixpkgs/pull/73505 is a NixOS test that reproduces this. The test passes, by applying the workaround described below. To reproduce the bug, remove the workaround.

#### Mechanism

In systemd 242, `systemd` would create `/etc/localtime` and `systemd-networkd` would grab timezone info from `/etc/localtime` as part of being a DHCP server. Everything is good so far.

systemd 243 introduced https://github.com/systemd/systemd/commit/09bef967d9cacb95bafab0882606cc3a57ac324e, which removed the creation of `/etc/localtime`, and thus `systemd-networkd` [fails to get timezone data](https://github.com/systemd/systemd/blob/efb536d0cbe2e58f80e501d19999928c75e08f6a/src/basic/time-util.c#L1393-L1395), and thus [fails to start a DHCP server](https://github.com/systemd/systemd/blob/efb536d0cbe2e58f80e501d19999928c75e08f6a/src/network/networkd-dhcp-server.c#L223-L225). In particular, not listening on `67/udp`.

https://github.com/systemd/systemd/commit/bc9ecd484f1ebfe0de8b567c90f6cd867fbd5894 will fix this by falling back to UTC if `/etc/localtime` does not exist.

Upstream bug: https://github.com/systemd/systemd/issues/14050

#### Solution

master: Backport https://github.com/systemd/systemd/commit/bc9ecd484f1ebfe0de8b567c90f6cd867fbd5894 or wait for systemd 244.

19.09: Backport https://github.com/systemd/systemd/commit/bc9ecd484f1ebfe0de8b567c90f6cd867fbd5894 .

#### Workaround
Set `EmitTimezone = false` in your network unit, or create `/etc/localtime`.

#### Metadata
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80-1.pvops.qubes.x86_64, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(user): `"nixpkgs-20.03pre197053.d08a7431561"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: systemd-networkd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73504

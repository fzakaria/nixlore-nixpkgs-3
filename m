From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /etc/sane.d/net.conf path collision
Date: Wed, 16 Oct 2019 15:29:57 +0000
Message-ID: <71236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71236
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
sane-backends provides a /etc/sane.d/net.conf configuration file, which is also produced by https://github.com/NixOS/nixpkgs/blob/076860e0340a5e4a909b9a710e186508b14d1c90/nixos/modules/services/hardware/sane.nix#L20

**To Reproduce**
Steps to reproduce the behavior:
1. `hardware.sane.enable = true;`
2. `nixos-rebuild switch`
3. ```collision between `/nix/store/cji2dqdf44wz4vwml7h63p6w9dm1gq4c-net.conf/etc/sane.d/net.conf' and `/nix/store/l6wr98y9nvxmi6xy4v5xjwr80jg6n639-sane-backends-1.0.27/etc/sane.d/net.conf'```

**Expected behavior**
No file conflict

**Additional context**
Add any other context about the problem here.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.09pre191617.4e60699fa72 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-20.03pre196836.1c40ee6fc44"`
 - channels(multun): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sane-backends
# a list of nixos modules affected by the problem
module: modules/services/hardware/sane.nix sane
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71236

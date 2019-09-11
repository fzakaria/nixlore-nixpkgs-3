From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nmbd and smbd pollute journalctl
Date: Wed, 11 Sep 2019 18:08:26 +0000
Message-ID: <68517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68517
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I see lots of logs like this from smbd and nmbd when running ```journalctl -b -p 3```:

```
Sep 11 12:28:23 dellbook nmbd[1604]: [2019/09/11 12:28:23.864569,  0] ../../lib/util/become_daemon.c:147(daemon_status)
Sep 11 12:28:23 dellbook nmbd[1604]:   daemon_status: daemon 'nmbd' : No local IPv4 non-loopback interfaces available, waiting for interface ...
Sep 11 12:28:23 dellbook nmbd[1604]: [2019/09/11 12:28:23.864632,  0] ../../source3/nmbd/nmbd_subnetdb.c:254(create_subnets)
Sep 11 12:28:23 dellbook nmbd[1604]:   NOTE: NetBIOS name resolution is not supported for Internet Protocol Version 6 (IPv6).
Sep 11 12:28:23 dellbook smbd[1612]: [2019/09/11 12:28:23.929872,  0] ../../lib/util/become_daemon.c:136(daemon_ready)
Sep 11 12:28:23 dellbook smbd[1612]:   daemon_ready: daemon 'smbd' finished starting up and ready to serve connections
```

**To Reproduce**
Steps to reproduce the behavior:
1. Enable samba
2. Reboot
3. Run ```journalctl -b -p 3```
4. Observe logs

**Expected behavior**
These logs should be in "notice" (5), not "err" (3).

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.09pre192418.e19054ab3cd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09pre192418.e19054ab3cd"`
 - channels(mbauer): `"nixpkgs-19.09pre192658.862e91dc6bc"`
 - nixpkgs: `/home/mbauer/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.samba
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68517

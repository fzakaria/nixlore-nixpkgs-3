From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tinc: Configuring a hostname as the Address fails
Date: Sat, 10 Aug 2019 11:46:45 +0000
Message-ID: <66432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66432
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When specifying a DNS name instead of an IP address as the `Address` entry for a tinc host, connection will fail with an error like the following:

```
Aug 10 13:23:50 machine-haless-03.cryto.net tincd[13425]: Error looking up machine-borg2-01.cryto.net port 655: Device or resource busy
Aug 10 13:23:50 machine-haless-03.cryto.net tincd[13425]: Could not set up a meta connection to machine_borg2_01_cryto_net
Aug 10 13:23:50 machine-haless-03.cryto.net tincd[13425]: Trying to re-establish outgoing connection in 30 seconds
```

When setting the IP address directly, it connects fine, with no further changes.

**To Reproduce**
Steps to reproduce the behavior:
1. Create a `services.tinc` configuration, with `AutoConnect = yes` in the `extraConfig`.
2. Set `Address` for a remote peer to a DNS name.

**Expected behavior**

Connection should succeed, assuming a correctly-configured peer.

**Additional context**

Only one reference can be found on the web for this issue, and it's in the #nixos channel, which suggests that this may be a NixOS-specific bug: https://logs.nix.samueldr.com/nixos/2018-08-30#1522242

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.56, NixOS, 19.03.173251.56d94c8c69f (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173251.56d94c8c69f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.tinc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66432

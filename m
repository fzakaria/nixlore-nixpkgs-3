From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octoprint fails on 19.09 due to aiohttp-3.5.4 being incompatible with python2.7
Date: Thu, 24 Oct 2019 19:40:38 +0000
Message-ID: <71940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71940
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Octoprint derivation does not build due to following error message:
```
error: aiohttp-3.5.4 not supported for interpreter python2.7
```



**To Reproduce**
Steps to reproduce the behavior:
1. Set channel to `19.09`
2. In `configuration.nix` set `services.octoprint.enable = true;`
3. Try building, will fail with `error: aiohttp-3.5.4 not supported for interpreter python2.7`

**Expected behavior**
Octoprint service starts.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.03.173619.d15a31f88a2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09.907.f6dac808387"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71940

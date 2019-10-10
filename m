From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade 19.03 -> 19.09: udev-rules fails to build
Date: Thu, 10 Oct 2019 21:37:00 +0000
Message-ID: <70934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70934
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Upgrading from 19.03 to 19.09 building `udev-rules` fails:
```
output '/nix/store/mvr7sarg9xg7m3bcglb1wdl9a1xnfais-udev-rules' is not allowed to refer to the following paths:
  /nix/store/2i0zwf4ax58799sd5smswn2r2wxrgxyh-mdadm-4.1
  /nix/store/8h3bgs39dhwkbyb8ii1fbb6zrcp4kd1p-coreutils-8.31
  /nix/store/a06zhnqhx12g4kyfcf1zyca9bhsaspc2-util-linux-2.33.2-bin
```
I have not applied any explicit settings to `services.udev`.

**Additional context**
System configuration I'm building: https://github.com/Tmplt/nixos-config/blob/19.09/systems/perscitia.nix

Full output of `nixops deploy`: https://gist.github.com/Tmplt/f595b0d8adab22729796bcaf9d24d31a

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173165.55b8860aa20 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173165.55b8860aa20, nixos-hardware"`
 - channels(tmplt): `"nixos-19.03.173553.6420e2649fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
but the upgrade is pinned to https://github.com/NixOS/nixpkgs-channels/commit/9bbad4c6254513fa62684da57886c4f988a92092

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70934

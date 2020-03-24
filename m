From: "unya" <unya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zoneminder has unpatched absolute paths
Date: Tue, 24 Mar 2020 03:51:21 +0000
Message-ID: <83260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83260
X-GitHub-Login: unya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Zoneminder has unpatched absolute path to `/bin/rm` in the Event handling module. This results in Event files not being deleted

**To Reproduce**
Steps to reproduce the behavior:
1. Install zoneminder
2. Generate few events
3. Attempt to delete those events
4. Verify that the files are still on disk
5. Can be extra-checked by running `zmaudit.pl` under `strace -f -e execve`

**Expected behavior**
Event files are deleted when requested by ZoneMinder UI or Filters

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.17, NixOS, 20.03pre212208.8130f3c1c2b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre212208.8130f3c1c2b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixpgs.zoneminder
# a list of nixos modules affected by the problem
module: services.zoneminder
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83260

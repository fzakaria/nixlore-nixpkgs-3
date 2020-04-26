From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scanning with hplip and hplip commands seem broken in nixos-unstable
Date: Sun, 26 Apr 2020 10:39:31 +0000
Message-ID: <86048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86048
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

In nixos-unstable, hplip seems to be quite broken.

**To Reproduce**

1. Install `simple-scan` and `hplipWithPlugin`
2. Enable hardware.sane and services.printing with hplip/hplipWithPlugins drivers.
3. Switch to the new configuration
4. Start "Document scanner": the scanner (from my hp photosmart premium) is not recognized

```
$ hp-diagnose_plugin 
[...]
ModuleNotFoundError: No module named 'gi'

$ hp-uiscan 
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```

**Expected behavior**

My HP Photosmart Premium should be detected by simple-scan.

**Notify maintainers**

/cc @ttuegel 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.09.git.87aea649013 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(cassou): `""`
 - channels(root): `"nixos-20.09pre222244.22a3bf9fb9e"`
 - nixpkgs: `/home/cassou/Documents/projects/nixos/system`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86048

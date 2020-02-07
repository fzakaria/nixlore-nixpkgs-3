From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemctl mask does not work
Date: Fri, 07 Feb 2020 10:05:11 +0000
Message-ID: <79437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79437
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`systemctl --runtime mask ... ` does not take effect

**To Reproduce**
Steps to reproduce the behavior:
```
 sudo systemctl --runtime mask sleep.target suspend.target hibernate.target hybrid-sleep.target
Created symlink /run/systemd/system/sleep.target → /dev/null.
Created symlink /run/systemd/system/suspend.target → /dev/null.
Created symlink /run/systemd/system/hibernate.target → /dev/null.
Created symlink /run/systemd/system/hybrid-sleep.target → /dev/null.

sudo systemctl --runtime is-enabled sleep.target suspend.target hibernate.target hybrid-sleep.target
enabled-runtime
enabled-runtime
enabled-runtime
enabled-runtime
```


**Expected behavior**
the output of the 2nd command should have contained `masked-runtime` 


**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.16, NixOS, 19.09.1993.d3d2de8b99b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(sarunas): `""`
 - channels(root): `"nixos-unstable-20.03pre211344.d5bf8b23592, nixos-19.09.1993.d3d2de8b99b"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/79437

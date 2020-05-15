From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-wayland cannot be started if it is already running
Date: Fri, 15 May 2020 15:23:08 +0000
Message-ID: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
running `firefox` when firefox is already open fails

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.firefox-wayland` (in a wayland environment, in my case, `sway`)
2. `firefox` or `xdg-open https://nixos.org`

**Expected behavior**
firefox to open

**Screenshots**
![2020-05-15T17:11:45,386625390+02:00](https://user-images.githubusercontent.com/30512529/82066036-30d6c680-96cf-11ea-9092-a3917206bc1d.png)

**Additional context**
[this](https://www.guyrutenberg.com/2020/03/21/xdg-open-fails-when-using-firefox-under-wayland/) didn't help
i suspect firefox isn't listening on dbus

**Notify maintainers**
@andir

**Metadata**
  doesn't seem particularly relevant
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.0-rc4, NixOS, 20.09.git.989228702ef (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `""`
 - channels(evils): `"nixos-20.09pre225673.8ba41a1e149, nixos-stable-20.03.1866.a7c70f2e10b, nixos-unstable-small-20.09pre225882.e4d710b1c94, nixpkgs-20.09pre225882.e4d710b1c94"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: firefox-wayland
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87895

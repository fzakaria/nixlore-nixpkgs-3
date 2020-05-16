From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reloading sway crashes stuff
Date: Sat, 16 May 2020 17:19:32 +0000
Message-ID: <87962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87962
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
reloading (not restarting) sway's config file causes apps to crash

**To Reproduce**
Steps to reproduce the behavior:
1. in `sway`, run wayland native firefox (`firefox-wayland` or `firefox` with `MOZ_ENABLE_WAYLAND=1` environmental variable set)
2. reload sway's configuration (i believe `swaymsg reload` does this though i do it via a keybinding)
3. observe firefox disappearing, its stdout contains something like: `Gdk-Message: 02:14:11.949: Lost connection to Wayland compositor.`

**Expected behavior**
sway to reload and firefox staying active just like the other open apps

**Additional context**
found trying to mess with `waybar`, reproduced by @betaboon who's running the same, though likely not related to that
on freenode `#sway` someone (presumably not running NixOS) couldn't reproduce this
@primeos is reporting sway itself crashing

**Notify maintainers**
@primeos @Synthetica9 for sway

**Metadata**
`/nix/store/jdvyrg22d1i8wf3mk5ajw6jr9angcj16-sway-1.4`
  nix-info -m
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.0-rc4, NixOS, 20.09.git.954fc73349a (Nightingale)`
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
attribute: sway
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87962

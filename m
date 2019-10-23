From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch causes my gnome wayland session to restart
Date: Wed, 23 Oct 2019 14:24:00 +0000
Message-ID: <71818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71818
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
Previously I ran Xorg and xfce on top of nixos, I have since upgraded to gnome and wayland. When I issue a nixos-rebuild switch --upgrade and it updates something to wayland or gdm I assume it causes the session to restart. I understand why it would do that but I think everyone would prefer the behavior we had with X before.

**To Reproduce**
Steps to reproduce the behavior:
1. Install nixos 19.09 wayland and gnome from cd
2.  do a nixos-rebuild switch --upgrade from a terminal 

**Expected behavior**
A clear and concise description of what you expected to happen.
I think it should just not restart the service, or fail to switch saying it couldnt do it because doing so would cause wayland to restart.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
- system: `"x86_64-linux"`
 - host os: `Linux 5.3.6, NixOS, 19.09.907.f6dac808387 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.907.f6dac808387, oldstable-19.03.173619.d15a31f88a2, unstable-20.03pre197685.f35f0880f2c"`
 - channels(mog): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71818

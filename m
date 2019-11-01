From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunderbird has no Wayland support
Date: Fri, 01 Nov 2019 04:56:46 +0000
Message-ID: <72405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72405
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Thunderbird supports Wayland upstream, as well as in other distros such as Gentoo[1], but that support is disabled in NixOS. 

\[1\]: https://gitweb.gentoo.org/repo/gentoo.git/tree/mail-client/thunderbird/thunderbird-68.2.1.ebuild#n512

**To Reproduce**
Steps to reproduce the behavior:
1. Setup / use Wayland WM (such as Sway)
2. Install pkgs.thunderbird
3. See that it runs on xWayland and is blurry on HiDPI displays.

**Expected behavior**
I expected Thundrbird to respect `MOZ_ENABLE_WAYLAND` and launched in wayland-native form.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 20.03pre199922.2f92befaf36 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre199922.2f92befaf36"`
 - channels(bemeurer): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute: thunderbird
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72405

From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.emacs.{enable, install} do not work
Date: Mon, 23 Sep 2019 09:47:36 +0000
Message-ID: <69287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69287
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Description**

_(the cause of this report, was remains of soft link in `~/.config/systemd/user/` and leftovers of overrides in `~/.config/systemd/user/emacs.service.d/`)_

`services.emacs.install` used to provide me a systemd user service.
Which was as such available by `systemctl --user {cat, enable, start, edit} emacs.service`.

After recent update (~a week ago), service dissapeared. I am on `nixos-unstable`, so the change causing this, is probably https://github.com/NixOS/nixpkgs/commit/cc125810cb4f305c5bcee937648ff3704f13c472#diff-754738b9bf80ce26b4b69e5e7216cb28

`services.emacs.enable` also does not work, does not provide me a user service.

Checked that there is also not any service for `root`.


**Reproducing**

* recent `nixos-unstable`.
* X11
* SDDM/KDE Plasma5.
* `emacs`

**Expected behavior**

Keys `services.emacs.{enable, install}` to provide services as before, for which they was created & according to documentation.

**Additional context**
Add any other context about the problem here.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03pre193781.d484f2b7fc0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos, unstable-20.03pre193781.d484f2b7fc0"`
 - channels(pyro): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
nixpkgs/nixos/modules/services/editors/emacs.nix
attribute:
  - services.emacs.install
  - services.emacs.enable
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69287

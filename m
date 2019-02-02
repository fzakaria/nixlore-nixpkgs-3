From: "vaartis" <vaartis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When installing Plasma/KDE, user-manager and accountsservice are not installed, therefore the user manager in settings does not work
Date: Sat, 02 Feb 2019 14:51:15 +0000
Message-ID: <55083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55083
X-GitHub-Login: vaartis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing Plasma, i found out that i could not change user settings, because the user manager was not installed, and after installing it, it did not work, because the accountsservice that it needs seems to not be it's dependency.

### Steps to reproduce

`services.xserver.desktopManager.plasma5.enable = true;`

Then, when one tries to open user manager from system settings, it says the desktop file "doesn't specify a library"
Hower, after installing user-manager and accountsservice, it works.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.18, NixOS, 19.03pre167858.f2a1a4e93be (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre167858.f2a1a4e93be"`
 - channels(vaartis): `"nixos-19.03pre167858.f2a1a4e93be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55083

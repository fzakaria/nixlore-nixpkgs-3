From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i18n.defaultLocale is not respected in many programs
Date: Wed, 12 Sep 2018 11:38:35 +0000
Message-ID: <46569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46569
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Here is an incomplete list of programs that don't respect the setting `i18n.defaultLocale`:

* Thunderbird
* Firefox
* konsole

For up-to-date Thunderbird and Firefox there is no easy way to switch the locale, so this is quite a blocker.

### Steps to reproduce

* Set `i18n.defaultLocale = "de_DE.UTF-8";` in the main config, switch to that config
* `nix-env -iA nixos.thunderbird`
* `thunderbird`
* All time stamps are displayed in AM/PM

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.68, NixOS, 19.03pre151837.ca2ba44cab4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `"nixos-19.03pre151837.ca2ba44cab4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46569

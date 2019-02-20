From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox is still trying to download updates
Date: Wed, 20 Feb 2019 18:26:52 +0000
Message-ID: <56098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56098
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Firefox Nightly (installed by https://github.com/mozilla/nixpkgs-mozilla/) pops up periodic messages saying that it can't download updates and prompting the user to install a new version.

In https://github.com/NixOS/nixpkgs/pull/47330, @garbas tried to patch the default preferences to disable Firefox from updating itself automatically. However, as of https://bugzilla.mozilla.org/show_bug.cgi?id=1420514, these preferences are not the intended way to do this any more; instead, we should be making this kind of change using the "policy engine". I don't know exactly how to do that.

### Steps to reproduce

- Install Firefox Nightly
- Use it for a few hours
- Observe the pop-up

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 18.09.2203.9bd45dddf81 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(ethan): `""`
 - channels(root): `"nixos-18.09.2203.9bd45dddf81, nixos-stable-18.03.132768.94d80eb7247"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56098

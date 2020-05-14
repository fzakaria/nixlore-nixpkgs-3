From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox crashes when opening file picker on first launch
Date: Thu, 14 May 2020 02:13:59 +0000
Message-ID: <87787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87787
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In certain cases, opening the file picker (whether to save an image or upload an image to a file host) will freeze the browser for a few seconds until it crashes.

**To Reproduce**
Steps to reproduce the behavior:
1. Launch Firefox
2. Browse to a file host such as https://catbox.moe/
3. Attempt to upload a file.

**Expected behavior**
Needless to say, I expect basic functionality to not freeze and crash the whole browser.

**Additional context**
I'm running Sway on Wayland. Firefox version 75.
This seems to happen pretty consistently after a fresh boot + browser launch. If I just rebooted, launched Firefox, and then try to use the file picker, I get a crash. After re-launching the browser, it tends to work normally afterward. I had a day recently where crashing was constant, but I can't re-create this. I think it was something like Sway had crashed and then I re-launched it from the same TTY instead of a new one, and in that session Firefox was buggier than usual, even having crashes when pasting things.

**Notify maintainers**

@edolstra

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.118, NixOS, 20.09pre225264.683c68232e9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre225264.683c68232e9"`
 - channels(brad): `"home-manager, nixos-20.09pre225264.683c68232e9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: firefox
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87787

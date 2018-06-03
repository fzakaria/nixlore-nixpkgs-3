From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terminus_font is not correctly installed
Date: Sun, 03 Jun 2018 18:11:40 +0000
Message-ID: <41423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41423
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The terminus_font ist not correctly installed and not available in the font cache

### Steps to reproduce
- enable the font:
```
fonts.fonts = with pkgs; [
terminus_font
 ];
```
- nixos-rebuild switch
- fc-list | grep -i term

While the font is not available, it is installed in the nix store:
/nix/store/ysmhxhvb9hf7sar4szz2a8jr9w78av1a-terminus-font-4.46


## Technical details
### NixOS details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.10, NixOS, 18.09pre140958.696c6bed4e8 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 - nix-channel: `https://nixos.org/channels/nixos-unstable`

### Device details
 - device: `20DLCTO1WW ThinkPad S1 Yoga 12`
 - cpu: `Intel(R) Core(TM) i7-5500U CPU @ 2.40GHz`
 - gpu: `Intel Corporation HD Graphics 5500 (rev 09)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41423

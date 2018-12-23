From: "hansjoergschurr" <hansjoergschurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kakoune: Unicode characters are broken on recent version
Date: Sun, 23 Dec 2018 14:57:23 +0000
Message-ID: <52725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52725
X-GitHub-Login: hansjoergschurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using a kakoune newer than `kakoune-unstable-2018-02-15` such as the current `kakoune-unstable-2018.10.2` the printing of Unicode characters is broken. This includes the border decoration of the help windows.

For example when opening this file in Kakoune: `https://raw.githubusercontent.com/sharpsaw/unicode-dots/master/eg/UTF-8-demo.txt` instead of the Unicode characters an invisible two space wide character is printed. When opened in Vim it works just fine. This behavior is consistent in multiple terminal emulators. 

`i8n.defaultLocale` is set to `en_CA.UTF-8` and running `locale` produces:
```
LANG=en_CA.UTF-8
LC_CTYPE="en_CA.UTF-8"
LC_NUMERIC="en_CA.UTF-8"
LC_TIME="en_CA.UTF-8"
LC_COLLATE="en_CA.UTF-8"
LC_MONETARY="en_CA.UTF-8"
LC_MESSAGES="en_CA.UTF-8"
LC_PAPER="en_CA.UTF-8"
LC_NAME="en_CA.UTF-8"
LC_ADDRESS="en_CA.UTF-8"
LC_TELEPHONE="en_CA.UTF-8"
LC_MEASUREMENT="en_CA.UTF-8"
LC_IDENTIFICATION="en_CA.UTF-8"
LC_ALL=
```

### Steps to reproduce
Install and run kakoune

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.03.133389.b551f89e256 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133389.b551f89e256"`
 - channels(hans): `"stable-18.03.133389.b551f89e256, unstable-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52725

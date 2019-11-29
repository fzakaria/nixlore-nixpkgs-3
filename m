From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -qa shows unfree software
Date: Fri, 29 Nov 2019 11:56:29 +0000
Message-ID: <74622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74622
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

As @samueldr described in https://github.com/NixOS/nixos-homepage/pull/300#issuecomment-559602207, `nix-env -qa` no longer respects the `config.allowUnfree` setting. Instead it always shows unfree software. This also means that https://nixos.org/nixos/packages.html shows unfree software.

**To Reproduce**
```
$ nix-env -f '<nixpkgs>' -I "nixpkgs=$PWD" -qa --arg config '{}' | grep '^google-chrome-[0-9]'
google-chrome-78.0.3904.87
```
**Expected behavior**

`nix-env -qa` should not show unfree software by default. This was the behaviour prior to https://github.com/NixOS/nixpkgs/commit/ae16dd1a15dfbe29c6a1de61c4cc23e2cd6487f0.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74622

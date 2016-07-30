From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?error:_attribute_=E2=80=98phonon-backend-gstreamer=E2=80=99_mis?= =?utf-8?q?sing?=
Date: Sat, 30 Jul 2016 03:42:12 +0000
Message-ID: <17374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17374
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild` fails with
`error: attribute ‘phonon-backend-gstreamer’ missing, at /home/peter/src/active/nixpkgs_unstable/nixos/modules/services/x11/desktop-managers/kde5.nix:151:9`

Removing that line makes it work.

Cc: @ttuegel 
### Steps to reproduce

Minimal configuration that triggers the issue:

```
{ pkgs, ... }:

{
  nix.useSandbox = true;

  services.xserver = {
    enable = true;
    displayManager.sddm.enable = true;
    desktopManager.kde5.enable = true;
  };
}
```
## Technical details
- NixOS: 16.09.git.0a4bdbfM (Flounder)
- Nix: nix-env (Nix) 1.11.2
- nixpkgs: 16.09pre86979.d458029

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17374

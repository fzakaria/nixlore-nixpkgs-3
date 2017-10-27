From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mlocate incorrectly warns about lack of user support
Date: Fri, 27 Oct 2017 13:57:22 +0000
Message-ID: <30864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30864
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild switch` prints `trace: warning: mlocate does not support searching as user other than root`

The message seems misleading as everything works as expected, even as a regular user.

### Steps to reproduce
    services.locate = {
      enable = true;
      locate = pkgs.mlocate;
    };

## Technical details

* System: (NixOS: `17.09.git.e1b01a0 (Hummingbird)`)
* Nix version: (`nix-env (Nix) 1.11.15`)
* Nixpkgs version: (`17.09.1547.2231575a7d`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30864

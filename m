From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcache userspace is installed unconditionally
Date: Tue, 06 Sep 2016 17:45:13 +0000
Message-ID: <18369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18369
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos/modules/tasks/bcache.nix` adds `bcache-tools` to the `systemPackage` set and adds the udev rule. 
Should this be optional (at least opt-out) to allow smaller system closure?
CC @lethalman 
### Steps to reproduce

Install NixOS
Look for bcache-tools in /nix/store
## Technical details
- System: Flounder (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: 1.11.3 (run `nix-env --version`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18369

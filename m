From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iperf: broken on darwin
Date: Wed, 19 Oct 2016 00:38:30 +0000
Message-ID: <19669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19669
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

iperf3 does not build on darwin
### Steps to reproduce

Consult the hydra [build log](http://hydra.nixos.org/build/42199642/log/raw)
## Technical details

I think `_mach_init_routine` needs to be added to `pkgs/os-specific/darwin/apple-source-releases/Libsystem/system_kernel_symbols` but I have not tested this as it requires a lot of compiling.
- System: darwin
- Nix version: 1.11.4
- Nixpkgs version: "17.03pre-git"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19669

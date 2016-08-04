From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Amdgpu error - X11 initialization failed
Date: Thu, 04 Aug 2016 08:56:51 +0000
Message-ID: <17504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17504
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Switching to the unstable channel, display-manager.service can't start up due to (I think) amdgpu driver failure. 
It may be the dubious line:
`amdgpu 0000:01:00.0: Invalid ROM contents`

[journalctl -b with hardware.opengl.driSupport32Bit = true](https://github.com/NixOS/nixpkgs/files/401182/journal.txt)
[journalctl -b with hardware.opengl.driSupport32Bit = false](https://github.com/NixOS/nixpkgs/files/401200/journal64.txt)
[lsmod.txt](https://github.com/NixOS/nixpkgs/files/401181/lsmod.txt)
### Steps to reproduce

Switch to unstable channel and `nixos-rebuild switch --upgrade`, with the following configuration.nix (and likely with the same video card as I have Radeon R9 380):
[hardware-configuration.nix](https://github.com/NixOS/nixpkgs/files/401202/hardware-configuration.nix.txt)  I don't have any hardware relevant line in configuration.nix and other imported files, except for maybe `hardware.pulseaudio.enable = true`.
## Technical details
- System: 16.09pre87839.99f63b4 (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre87839.99f63b4
- Videocard: Radeon R9 380 (tonga)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17504

From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The Virtualbox build does not respect the CPU limit set by nix.buildCores
Date: Fri, 22 Apr 2016 06:21:08 +0000
Message-ID: <14886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14886
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Virtualbox does not respect nix.buildCores.
### Steps to reproduce

Force virtualbox to build from source: 
- Use a non-standard kernel (kernel 4.3 on nixos-6.3 for me) and enable virtualisation.virtualbox.host.enable is one way to do it.
- Check 'ps -eH x' and see nix-daemon running multiple gcc/g++ invocations for the build.
## Technical details
- System: 16.03.616.4ac4b35
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.616.4ac4b35
- Linux 4.3.6 #1-NixOS SMP Fri Feb 19 22:35:24 UTC 2016

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14886

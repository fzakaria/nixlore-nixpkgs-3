From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: running `nixos-rebuild switch` in fresh virtualbox image bricks the vm by removing demo user
Date: Mon, 25 Apr 2016 12:35:12 +0000
Message-ID: <14970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14970
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `nixos-rebuild switch` in a fresh VirtualBox appliance removes the demo user and logs you out, and there is no way to log in.

Apparently, the virtualbox image's active configuration includes https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/demo.nix via https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/virtualbox-demo.nix but it is not present in `/etc/nixos/configuration.nix`. 
It is unexpected that the active configuration does not match `/etc/nixos/configuration.nix`. Worse is that rebuilding bricks the vm.

Suggested solution: add `profiles/demo.nix` to `/etc/nixos/configuration.nix` in the image. Not sure if `nixos-generate-config` is involved. Also, run `nixos-rebuild switch` in the vm before shipping, so that running it on a freshly downloaded image does nothing.
### Steps to reproduce
1. Download VirtualBox appliance, in my case:
   http://releases.nixos.org/nixos/16.03/nixos-16.03.616.4ac4b35/nixos-16.03.616.4ac4b35-x86_64-linux.ova
2. Import appliance in virtualbox (I used default settings) and start it
3. log in with user: demo, password: demo
4. run `sudo nixos-rebuild switch`
   When it finishes, you are logged out, the demo user is removed, and there is no way to log in.
## Technical details
- System: NixOS 16.03.616.4ac4b35 (Emu)
- Nix version: 1.11.2
- Nixpkgs version: 16.03.616.4ac4b35

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14970

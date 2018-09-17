From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slimserver service in 18.09 fails to start
Date: Mon, 17 Sep 2018 23:42:33 +0000
Message-ID: <46813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46813
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As written in the title, the SlimServer distributed with NixOS 18.09 fails to start and writes the following lines into the log:
```
The following CPAN modules were found but cannot work with Logitech Media Server:
  Audio::Scan (loaded <not found>, need 0.93)
To fix this problem you have several options:
1. Install the latest version of the module(s) using CPAN: sudo cpan Some::Module
2. Update the module's package using apt-get, yum, etc.
3. Run the .tar.gz version of Logitech Media Server which includes all required CPAN 
```
### Steps to reproduce

Enable slimserver by adding the following line to configuration.nix:

  services.slimserver.enable = true;

Then build & install this configuration. Then try to connect to the port 9000
using a browser  and check that it isn't running  and verify that the service  has written the above lines in the log by running `journalctl -eu slimserver`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.7, NixOS, 18.09pre-git (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09beta228.8468a4bfc74, unstable-18.09pre140440.e86be6919ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

cc @phile314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46813

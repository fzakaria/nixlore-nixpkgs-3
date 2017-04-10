From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading `btrfs-progs` requires changes in nixos-generate-config.pl & install-grub.pl btrfs logic
Date: Mon, 10 Apr 2017 23:28:10 +0000
Message-ID: <24810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24810
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `nix-rebuild switch` on a system with a btrfs root, would usually produce:

```
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
```

I now get:

```
building Nix...
building the system configuration...
updating GRUB 2 menu...
Btrfs did not return a path for the subvolume at /
warning: error(s) occurred while switching to the new configuration
```

### Steps to reproduce

If I revert  Ic0cef0425eff1db8ddc07e78ea5aa16eb4a9666b which updated `btrfs-tools` everything works as expected.

## Technical details

* System: (NixOS: 17.09.git.2e81962 (Hummingbird))
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09.git.2e81962a71"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24810

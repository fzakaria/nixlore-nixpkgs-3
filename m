From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-collect-garbage does not remove systemd-boot entries
Date: Mon, 10 Dec 2018 15:08:56 +0000
Message-ID: <51834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51834
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After running `nix-collect-garbage -d`, unbootable menu entries remain at `/boot/loader/entries/nixos-generation-*`

### Steps to reproduce

1. Have at least 2 generations
2. `nix-collect-garbage -d`
3. `cat /boot/loader/entries/nixos-generation-nixos-generation-1.conf`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

Currently unable to run this - system was built using local copy of `nixpkgs` on `master`. https://gist.github.com/cyounkins/ec58203f9f223a66f827e4debd9d6c2d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51834

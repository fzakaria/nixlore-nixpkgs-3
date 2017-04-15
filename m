From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i2pd: service fails to start automatically
Date: Sat, 15 Apr 2017 10:21:32 +0000
Message-ID: <24925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24925
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Service failed to start automatically both after rebuild and reboot.

Starting service manually (`systemctl start i2pd`) works.

Service probably tries to start before network is up.

### Steps to reproduce
1. `services.i2pd.enable = true;`
2. `nixos-rebuild switch`


## Technical details

* System: 17.09pre105553. da20d0e488 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09pre105553.da20d0e488"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24925

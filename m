From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling `services.restya-board` results in type error for `phpfpm.poolConfigs`
Date: Fri, 14 Jun 2019 15:08:10 +0000
Message-ID: <63128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63128
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
error: The option value `services.phpfpm.poolConfigs.restya-board' in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/web-apps/restya-board.nix' is not of type `strings concatenated with "\n"'.
```


### Steps to reproduce
Set `services.restya-board.enable = true;` in a NixOS configuration.


## Technical details
It looks like #56625 changed the type of `services.phpfpm.poolConfigs.restya-board` from a string to a set, which the configuration does not see as compatible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63128

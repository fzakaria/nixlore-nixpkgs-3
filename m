From: "khoi-nguyen" <khoi-nguyen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LUA_PATH and LUA_CPATH wrongly defined in prosodyctl
Date: Sat, 09 Jul 2016 16:06:07 +0000
Message-ID: <16816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16816
X-GitHub-Login: khoi-nguyen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Prosody on master doesn't start because the `LUA_PATH` and `LUA_CPATH` variables aren't declared properly in `bin/prosodyctl`. Since the variables contain `?`, the strings must be quoted.
### Steps to reproduce

Just install Prosody on unstable and try to start the service.
## Technical details
- System: 16.09pre85931.125ffff (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre85931.125ffff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16816

From: "tsurai" <tsurai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildbot-master: masterCfg defaults to null but expects a String
Date: Sun, 16 Apr 2017 12:35:24 +0000
Message-ID: <24951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24951
X-GitHub-Login: tsurai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The option masterCfg of buildbot-master expects a string but defaults to null causing an error when trying to build the system configuration.

``error: The option value `services.buildbot-master.masterCfg' in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/services/continuous-integration/buildbot/master.nix' is not a string.``

### Steps to reproduce
Don't configure the option masterCfg of  buildbot-master.

## Technical details

* System: 17.03.981.a7ebf59aa7 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03.981.a7ebf59aa7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24951

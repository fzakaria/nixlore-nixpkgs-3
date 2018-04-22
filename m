From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/keymap: non-deterministic failures
Date: Sun, 22 Apr 2018 10:11:11 +0000
Message-ID: <39330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39330
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `keymap` tests fail non-deterministically on hydra, which frequently delays nixos channels.
Applies to master and 18.03. These failures have occured since at least December 2017. 
Some recent examples: 

- master: https://hydra.nixos.org/build/72687103
- 18.03: https://hydra.nixos.org/build/73077967, https://hydra.nixos.org/build/73075854

I believe this is caused by fragile test cases rather than a real problem with the keymaps. Will investigate and try to improve the tests.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39330

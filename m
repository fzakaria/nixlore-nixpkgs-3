From: "kototama" <kototama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Skype produces no sound in 16.03
Date: Sun, 03 Apr 2016 18:57:55 +0000
Message-ID: <14427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14427
X-GitHub-Login: kototama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Skype does not produce any sounds in NixOS 16.03.
### Steps to reproduce

Starts skype from the command line or menu. No sound is emitted after entering login or when calling the Skype test account.
## Technical details
```
$ nixos-version 
16.03.498.f8a5d1e (Emu)

$ nix-env --version
nix-env (Nix) 1.11.2

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.498.f8a5d1e"
```
## Workaround

Installing `apulse` and running `apulse skype` works.
## Related issues

Maybe related to #13895

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14427

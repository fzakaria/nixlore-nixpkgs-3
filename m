From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?kobodeluxe_=E2=80=93_cannot_save_player_profile_and_savegames?=
Date: Fri, 08 Sep 2017 12:13:36 +0000
Message-ID: <29111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29111
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Kobo Deluxe is a neat game and it runs fine on NixOS (thanks!), but due to permission problems it cannot save the player profiles and therefore save game progress.

### Steps to reproduce

1. install kobodeluxe
2. run `kobodl`
3. save a player profile
4. see error both in-game and in the console output (if you start it from a terminal emulator).
5. notice after you stop playing, that neither the high-score nor progress were saved and if you quit and start `kobodl` again, you have to create a player profile again from scratch

Relevant portion of the console output:
```
[26323] ERROR: Couldn't resolve player profile path 'SCORES>>z.1000'!
[26323] Created new player profile '<NO FILE!>' for player 'z'
[26323] Failed to save player profile - no file name!
```
##  Proposed solution

@cleverca22 suggested on IRC that a solution could be to simply patch it to save to `$HOME` instead of to `--prefix`

## Technical details

* System: NixOS 17.09beta43.0fd7ef61b2 (Hummingbird)
* Nix version: 1.11.14
* Nixpkgs version: 17.09beta43.0fd7ef61b2
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29111

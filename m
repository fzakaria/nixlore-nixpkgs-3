From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ino` can't find boards.txt
Date: Wed, 31 May 2017 13:28:40 +0000
Message-ID: <26274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26274
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`ino` (the command line arduino build tool) needs (among other things, like avr-gcc) a boards.txt file telling it what parameters to use for each model of arduino. That file is present in arduino-core, but in the wrong place.

### Steps to reproduce
Install `ino` (which automatically installs `arduino-core` as well), then try to use it:
```
$ nix-shell -p ino
$ ino list-models                                                                                       
Searching for Board description file (boards.txt) ... FAILED
Board description file (boards.txt) not found. Searched in following places: 
  - /nix/store/8w6nhga46z9b23f5k90blmjzcj7hv3dv-arduino-core-1.6.12/share/arduino/hardware/arduino
  - /usr/share/arduino/hardware/arduino
```

It looks like boards.txt is actually in `/nix/store/8w6nhga46z9b23f5k90blmjzcj7hv3dv-arduino-core-1.6.12/share/arduino/hardware/arduino/avr/`.

## Technical details

* System: (NixOS: 17.09pre107928.65477dcd34 (Hummingbird))
* Nix version: (nix-env (Nix) 1.11.9)
* Nixpkgs version: ("17.09pre108200.13f2f8673b")
* Sandboxing enabled: (build-use-sandbox = true)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26274

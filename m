From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs/games/openra requires python to run
Date: Sun, 05 Nov 2017 16:38:27 +0000
Message-ID: <31282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31282
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package nixpkgs/pkgs/games/openra/default.nix uses a shell script to launch a game with the mono runtime.
This shell script (`.launch-game.sh-wrapped`) calls a python oneliner to find the path to the shell script (and presumably the openra binaries?).
However python doesn't seem to be available (or is called in the wrong way?).
As a result the game cannot start.

### Steps to reproduce

Start openra: `nix-env -i openra ; openra`
From the drop down selection box, select the mod "Red Alert" and click on "ok".
At this point the script fails to launch the actual game.

**Running from a nix-shell like this does work:**
`nix-shell -p python openra --command openra`

## Technical details

* System: NixOS 17.09.1989.a86c8599a4 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: "17.09.1989.a86c8599a4"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31282

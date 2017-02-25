From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urxvtd service doesn't work first time
Date: Sat, 25 Feb 2017 23:22:26 +0000
Message-ID: <23193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23193
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With the urxvtd service enabled on NixOS, the first instance of `urxvtc` does not display anything, but keeps running. All following instances work as expected. This differs from the behaviour of not enabling the urxvtd service and just running `urxvtd` manually, where everything works as expected.


### Steps to reproduce
Set `services.urxvtd.enable = true;`. Reboot and log in. Open a non-urxvt terminal and run `urxvtc` from it.

I'm running on XFCE with XMonad, and the problem has been reproduced on plain XMonad.


## Technical details

* System: 17.03.git.183eeb3 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03.git.183eeb3c0f"

----

/cc @siddharthist @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23193

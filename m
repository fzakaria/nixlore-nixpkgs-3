From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: displayManager.job.logsXsession does not work like expected
Date: Fri, 08 Sep 2017 08:14:37 +0000
Message-ID: <29106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29106
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`config.services.xserver.displayManager.job.logsXsession` does not work like expected.
In the description of this option it says:
> Whether the display manager redirects the
> output of the session script to
> <filename>~/.xsession-errors</filename>.

### Steps to reproduce

If this option is set to `true` and `config.services.xserver.displayManager.logToJournal` is set to `false` (which is by the way not intentional in the description of these options) the condition in [this line](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L75) is not met although it should be `true` to match the expected behaviour.

## Technical details

* System: `nixos-version` `17.03.1775.56da88a298 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.13`
* Nixpkgs version: `"17.03.1775.56da88a298"`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29106

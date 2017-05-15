From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-gc-start[19181]: error: $XDG_CONFIG_HOME and $HOME are not set
Date: Mon, 15 May 2017 15:16:17 +0000
Message-ID: <25805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25805
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nix-gc service fails to run on 17.03 using nixUnstable.  Seems likely it's the same basic problem as [nix-daemon issue with same error](https://github.com/NixOS/nix/pull/1366).  Hopefully the fix is similarly straightforward?

### Steps to reproduce

* (On 17.03)
* Use nixUnstable as `nix.package`
* Enable `nix.gc.automatic` in configuration.nix
* Let it run or start it manually
* Observe error message about XDG_CONFIG_HOME/HOME and service failure

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25805

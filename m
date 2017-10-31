From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tvheadend missing bzip2 dependency
Date: Tue, 31 Oct 2017 05:02:57 +0000
Message-ID: <31021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31021
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I see the following error in tvheadend logs:
```
tvheadend[12399]: spawn: /bin/sh: bzip2: command not found
tvheadend[12399]: spawn: /nix/store/zcscqvgya0582mp7nvkvc97l6invhm8c-gnutar-1.29/bin/tar: /var/lib/tvheadend/.hts/tvheadend/backup/unknown.tar.bz2: Cannot write: Broken pipe
```
It also says:
```
tvheadend[12399]: config: please, do not report this as an error, you may use --nobackup option
```
But I thought it might be better to support the backup by default. Perhaps `bzip2` should be added to `propagatedBuildInputs` of tvheadend derivation?

### Steps to reproduce

Enable tvheadend services, that is, set `services.tvheadend.enable = true;` in `configuration.nix`. See logs with `journalctl -u tvheadend`.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
# nixos-version
17.09.1880.ac2bb5684c (Hummingbird)
```
* Nix version: (run `nix-env --version`)
```
# nix-env --version
nix-env (Nix) 1.11.15
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

(This didn't work properly, I guess I have some weird setting in nix paths..)

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
# grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = true
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31021

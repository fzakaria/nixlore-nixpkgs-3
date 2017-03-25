From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups-config broken with b8685dd (nixos-unstable)
Date: Sat, 25 Mar 2017 22:56:13 +0000
Message-ID: <24339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24339
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With the split of cups into more parts the tool cups-config which provides library paths etc stopped working. Cups filters use this command to pinpoint locations. Without a working cups-config for example `cups-dymo` stopped building ( http://sprunge.us/cTha )

It seems the setting of the configure flags in pkgs/misc/cups/default.nix#35 results in the hardcoded string `$(lib)` and `$(out)`:
```
~/nixpkgs /nix/store/gfwpsv3vp9hvjkmg69schp5yxiyf4a4f-cups-2.2.2-dev/bin/cups-config 
/nix/store/gfwpsv3vp9hvjkmg69schp5yxiyf4a4f-cups-2.2.2-dev/bin/cups-config: line 19: lib: command not found
/nix/store/gfwpsv3vp9hvjkmg69schp5yxiyf4a4f-cups-2.2.2-dev/bin/cups-config: line 20: lib: command not found
/nix/store/gfwpsv3vp9hvjkmg69schp5yxiyf4a4f-cups-2.2.2-dev/bin/cups-config: line 25: out: command not found
/nix/store/gfwpsv3vp9hvjkmg69schp5yxiyf4a4f-cups-2.2.2-dev/bin/cups-config: line 26: out: command not found
/nix/store/gfwpsv3vp9hvjkmg69schp5yxiyf4a4f-cups-2.2.2-dev/bin/cups-config: line 28: out: command not found
/nix/store/gfwpsv3vp9hvjkmg69schp5yxiyf4a4f-cups-2.2.2-dev/bin/cups-config: line 29: lib: command not found
Usage: cups-config --api-version
       cups-config --build
       cups-config --cflags
       cups-config --datadir
       cups-config --help
       cups-config --ldflags
       cups-config [--image] [--static] --libs
       cups-config --serverbin
       cups-config --serverroot
       cups-config --version
```

### Steps to reproduce

`nix-shell -p cups --run cups-config`

## Technical details

* System: 17.03.git.53a2baa (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 64f96732bbd87172a154ed3d1c51d575b56e7340

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24339

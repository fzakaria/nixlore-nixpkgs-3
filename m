From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plex fails to start due to permissions problem
Date: Sun, 19 Mar 2017 23:49:01 +0000
Message-ID: <24090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24090
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Original Issue Title
"plex fails to run, can't find needed libraries"
## Issue description

Plex fails to run, fails to find needed libraries.

### Steps to reproduce
```
$ nix-build '<nixos>' -A plex
/nix/store/wywsml8sybwkfgjpxnvh4akf147p4l0i-plex-1.3.3.3148
$ /nix/store/wywsml8sybwkfgjpxnvh4akf147p4l0i-plex-1.3.3.3148/usr/lib/plexmediaserver/Plex\ Media\ Server
/nix/store/wywsml8sybwkfgjpxnvh4akf147p4l0i-plex-1.3.3.3148/usr/lib/plexmediaserver/Plex Media Server: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
Looks like [we already take steps to make this available by symlinking it over](https://github.com/NixOS/nixpkgs/blob/cbe1218cc90de4ddc79b37c52c348b0b4b062edc/pkgs/servers/plex/default.nix#L47), not sure what broke between that doing the trick and now.

Haven't looked much further into this, sorry.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
**`17.03beta501.acb7958`**
* Nix version: (run `nix-env --version`)
**`nix-env (Nix) 1.11.7`**
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
**`"17.03beta501.acb7958"`**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24090

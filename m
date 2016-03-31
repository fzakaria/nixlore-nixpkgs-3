From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncthing: run daemon with dedicated user as default
Date: Thu, 31 Mar 2016 16:23:49 +0000
Message-ID: <14346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14346
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested in a NixOS vm
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #14304

This PR creates a user and a group (defaults to "syncthing") to run syncthing when none is given. This way the service works just by setting `services.syncthing.enable = true;`

I also tried setting the permissions of `dataDir` to allow user access just by adding "syncthing" to `<username>.extraGroups` however it seems these changes are overwritten by syncthing when it starts: I tried with `postStart` and `facl -R -m` but it won't work. If no one can figure this out I'll just remove it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14346
base-commit: d8abfc87c62477fb8e9afaa22bec1c763f80c62e

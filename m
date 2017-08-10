From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phantomjs2 does not find libQt5Sensors.so.5
Date: Thu, 10 Aug 2017 18:17:38 +0000
Message-ID: <28112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28112
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Since 1ff2c65acfb7361423ed877c1b066ca4543e0c4a has been merged, trying to run `phantomjs` results in the following error:
```
phantomjs: error while loading shared libraries: libQt5Sensors.so.5: cannot open shared object file: No such file or directory
```

### Steps to reproduce
* Open a shell using `nix-shell -p phantomjs2`
* Run `phantomjs`.

## Technical details

* System: Archlinux 64bit
* Nix version: 1.11.13(run `nix-env --version`)
* Nixpkgs version: after commit 1ff2c65acfb7361423ed877c1b066ca4543e0c4a
* Sandboxing enabled: no

I tried just adding `qtsensors` to `buildInputs` but that doesn’t seem to help.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28112

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bump mongodb-compass from 1.17 -> 1.21 (crashes on nixos-unstable)
Date: Tue, 26 May 2020 19:53:38 +0000
Message-ID: <88971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88971
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I wanted to try mongodb-compass for a new project but the nixos-unstable version crashes on startup. I tried a 30sec bump but it's more involving apparently:

https://www.mongodb.com/download-center/compass

```
➜ nix-build -A mongodb-compass                                                                                                ~/nixpkgs
these derivations will be built:
  /nix/store/5jbpg1vk0gzbzf9y6bqjda67xi197s0b-mongodb-compass-1.21.2.drv
building '/nix/store/5jbpg1vk0gzbzf9y6bqjda67xi197s0b-mongodb-compass-1.21.2.drv'...
tar: ./usr/lib/mongodb-compass/chrome-sandbox: Cannot change mode to rwsr-xr-x: Operation not permitted
tar: Exiting with failure status due to previous errors
dpkg-deb: error: tar subprocess returned error exit status 2
note: keeping build directory '/tmp/nix-build-mongodb-compass-1.21.2.drv-0'
```
If anyone has another mongodb gui to recommend I would be glad to try it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88971

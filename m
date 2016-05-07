From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypyPackages scripts are missing PYTHONPATH entries
Date: Sat, 07 May 2016 21:33:21 +0000
Message-ID: <15297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15297
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

python modules built for pypy are wrapped including only pypy's own site-packages, and not dependencies' site-packages or the module's own.
### Steps to reproduce

```

$ nix-build -A pypyPackages.pbr
$ ./result/bin/pbr
$ grep PYTHONPATH ./result/bin/pbr

```
## Technical details
- System: 16.09pre82504.a42f845 (Flounder)
- Nix version: nix-env (Nix) 1.11.24
- Nixpkgs version: I tried @a42f845 and @551296a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15297

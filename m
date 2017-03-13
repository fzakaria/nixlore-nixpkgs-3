From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ipython not building for python 3.3, 3.4
Date: Mon, 13 Mar 2017 13:02:43 +0000
Message-ID: <23839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23839
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
ipython only builds with python 3.5 or 2.7. Reason is unclear, [here's the log](https://github.com/NixOS/nixpkgs/files/838231/log.txt).

### Steps to reproduce
```
nix-build --no-out-link -E 'with import <nixpkgs> {}; python33.withPackages (ps: with ps; [ipython])'
nix-build --no-out-link -E 'with import <nixpkgs> {}; python34.withPackages (ps: with ps; [ipython])'
```
## Technical details

* System: 17.03beta320.ade5837 (Gorilla)
* Nix version: 1.11.7
* Nixpkgs version: "17.03beta320.ade5837"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23839

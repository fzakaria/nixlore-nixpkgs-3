From: "lbodor" <lbodor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage fails to rsync contents
Date: Thu, 24 Nov 2016 02:33:03 +0000
Message-ID: <20673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20673
X-GitHub-Login: lbodor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

dockerTools.buildImage fails with:
```
cannot delete non-empty directory: share/man
could not make way for new symlink: share/man
```
### Steps to reproduce
```
curl https://gist.githubusercontent.com/lbodor/378b048a2702513251ec4243385ba4d5/raw/77138c9135ee1cf7b01f12501981255b2b1a41f1/docker-tools-rsync > test.nix
nix-build test.nix
```
## Technical details

* System: 17.03pre95306.a24728f (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03pre95306.a24728f"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20673

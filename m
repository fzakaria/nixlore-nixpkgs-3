From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install texlive.biblatex
Date: Tue, 10 May 2016 09:47:09 +0000
Message-ID: <15350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15350
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to install texlive.bibtex, I get:

```
output path ‘/nix/store/6js3as0478x3k9ifqp06ryk5xx0jipn1-biblatex.tar.xz’ should have md5 hash ‘be5f4721eb30254a07a237909b10cd0f’, instead has ‘18b0966c02db0afdc0b239aa234ef8e1’
fetching path ‘/nix/store/kr6vvm3dd1dyplw4ynz7bqvvh244pylw-cairo-1.14.6’...
cannot build derivation ‘/nix/store/6g31sxf5byd5jfi4301pq60ki58zw089-texlive-biblatex-2.9a.drv’: 1 dependencies couldn't be built
killing process 24009
cannot build derivation ‘/nix/store/xpr0y6r3rd06bi0fsaci9i2ghka351wk-texlive-combined-2015.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xpr0y6r3rd06bi0fsaci9i2ghka351wk-texlive-combined-2015.drv’ failed
/home/ywen/.nix-profile/bin/nix-shell: failed to build all dependencies
```
### Steps to reproduce

`nix-shell -p 'texlive.combine { inherit (texlive) biblatex scheme-small; }'`
## Technical details
- System: Ubuntu 15.10
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: 16.09pre82942.3853d1e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15350

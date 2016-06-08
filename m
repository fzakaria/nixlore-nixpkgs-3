From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug report instructions are flawed
Date: Wed, 08 Jun 2016 21:56:24 +0000
Message-ID: <16081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16081
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You claim:
```
#!/bin/sh
if ! ~/.nix-profile/bin/nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion; then 
  echo Flawed
fi
```
should not output Flawed.

However, I get:
```
error: file ‘nixpkgs’ was not found in the Nix search path (add it using $NIX_PATH or -I)
```
from the Nix command, (and obviously, it will also print Flawed in the script above)
## Technical details
- System: Ubuntu LTS 14.04.3
- `~/.nix-profile/bin/nix-shell --version`:  nix-shell (Nix) 1.11.2

The manual talks about setting `NIX_PATH`, but it seems rather odd that one _has_ to set it, since one is already using channels to begin with. Additionally, the documentation also talks about github URLs, which don't actually exist anymore (because the dropped the archive feature, which also looks a bit sloppy).

My recommendation would be to use whatever URL is associated with the channel configured by the user if `NIX_PATH` is not set. This is also a consistency issue, since e.g. `nix-env -i nix` does work without annoying the user about `NIX_PATH`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16081

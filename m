From: "mazhe" <mazhe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freebsd: stdenv path after /usr/bin
Date: Mon, 27 Jun 2016 09:37:45 +0000
Message-ID: <16549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16549
X-GitHub-Login: mazhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm currently trying to build a package on FreeBSD following the manual: http://nixos.org/nixpkgs/manual/#chap-quick-start ; but every command fails due to the build procedure calling the "base" commands (sed, make, etc) which lacks support for GNUisms, despite building a stdenv environment that link the needed tools.

I'm not sure to where to begin investigation as I don't really understand yet how PATH is built in the stdenv package... Maybe I did not initialized my env properly?
### Steps to reproduce

```
# clean environment (nix 1.11.2 installed, /nix empty, gnu tools installed via pkg)

$ source /usr/local/etc/profiles.d/nix.sh
$ nix-channel --update
[...]

$cd nixpkgs
$ nix-build -v -A mypackage
[...]
config.status: executing default commands
building
make flags: SHELL=/nix/store/giz956ygdak927zm6kiikpb24klll6bd-trivial-bootstrap-tools/bin/bash    
usage: make [-BeikNnqrstWwX] 
            [-C directory] [-D variable] [-d flags] [-f makefile]
            [-I directory] [-J private] [-j max_jobs] [-m directory] [-T file]
            [-V variable] [variable=value] [target ...]
builder for ‘/nix/store/yr3c3wchqrj4zk4lwzz7kzijicsggsrc-apr-1.5.2.drv’ failed with exit code 2
```
## Technical details
- System: FreeBSD 10.3
- Nix version: 1.11.2
- Nixpkgs version: nix-instantiate not found?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16549

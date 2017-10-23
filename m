From: "dieggsy" <dieggsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [chicken scheme] chicken-install uses incorrect path for csc
Date: Mon, 23 Oct 2017 11:01:24 +0000
Message-ID: <30715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30715
X-GitHub-Login: dieggsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to install a chicken egg using chicken-install (shell used as an example), I'm getting the following error:
```
retrieving ...
connecting to host "chicken.kitten-technologies.co.uk", port 80 ...
requesting "/henrietta.cgi?name=loop&mode=default" ...
reading response ...
HTTP/1.1 200 OK
Date: Mon, 23 Oct 2017 10:55:41 GMT
Server: Apache/2.2.31 (Unix) DAV/2 PHP/5.5.36 mod_fastcgi/2.4.6
Connection: close
Transfer-Encoding: chunked
Content-Type: text/plain
reading chunks ...
reading files ...
  ./loop-support.scm
  ./loop.meta
  ./loop.scm
  ./loop.setup
 loop located at /tmp/temp185d.13989/loop
checking platform for `loop' ...
checking dependencies for `loop' ...
install order:
("loop")
installing loop:1.4 ...
changing current directory to /tmp/temp185d.13989/loop
  '/nix/store/784ng96yrznc0qyf86v67z3j0bvxhpva-chicken-4.11.0/bin/csi' -bnq -setup-mode -e "(require-library setup-api)" -e "(import setup-api)" -e "(setup-error-handling)" -e "(extension-name-and-version '(\"loop\" \"1.4\"))" 'loop.setup'
make: making loop-support.so
  '/usr/local/bin/csc' -feature compiling-extension -setup-mode    -s -O2 -d1 loop-support.scm -j loop-support
sh: 1: /usr/local/bin/csc: not found
make: Failed to make loop-support.so: shell command failed with nonzero exit status 32512:

  '/usr/local/bin/csc' -feature compiling-extension -setup-mode    -s -O2 -d1 loop-support.scm -j loop-support

Error: shell command failed with nonzero exit status 32512:

  '/usr/local/bin/csc' -feature compiling-extension -setup-mode    -s -O2 -d1 loop-support.scm -j loop-support


Error: shell command terminated with nonzero exit code
17920
"'/nix/store/784ng96yrznc0qyf86v67z3j0bvxhpva-chicken-4.11.0/bin/csi' -bnq -setu...
```
Which implies chicken is trying to use `/usr/local/bin/csc` instead of `~/.nix-profile/bin/csc`

### Steps to reproduce
```shell
nix-env -i chicken
chicken-install shell # or any other extension
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
No LSB modules are available.
Distributor ID:	Ubuntu
Description:	Ubuntu 17.04
Release:	17.04
Codename:	zesty
```
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.15`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"18.03pre118061.69607d7662"`
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`grep: /etc/nix/nix.conf: No such file or directory`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30715

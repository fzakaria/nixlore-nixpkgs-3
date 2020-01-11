From: "romanofski" <romanofski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env --install elinks fails with attribute 'fromTOML' missing
Date: Sat, 11 Jan 2020 05:21:10 +0000
Message-ID: <77486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77486
X-GitHub-Login: romanofski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing elinks in the current unstable channel fails with:
```
$ nix-env --version

nix-env (Nix) 2.0.4

$ nix-instantiate --eval -E 'with import <nixpkgs> {}; lib.version or lib.nixpkgsVersion'
"20.03pre207234.ec29bb50bf4"

$ nix-env --install elinks
error: attribute 'fromTOML' missing, at /nix/store/ka51kjngvk4qdqjgmclvj9jqbhqdgnw2-nixpkgs-20.03pre207234.ec29bb50bf4/nixpkgs/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix:27:20
(use '--show-trace' to show detailed location information)
The command "nix-env --install elinks" exited with 1.
```
**To Reproduce**
Steps to reproduce the behavior:
1. Subscribe to the unstable channel
2. Try to install elinks with `nix-env install elinks`
3. see above error message

**Expected behavior**
Installation succeeds and installs elinks

**Screenshots**
None, but I have our current travis build failing at:

https://travis-ci.org/purebred-mua/purebred/jobs/632490879?utm_medium=notification&utm_source=github_status

**Additional context**
None

**Metadata**
```
$ nix-env --version

nix-env (Nix) 2.0.4

$ nix-instantiate --eval -E 'with import <nixpkgs> {}; lib.version or lib.nixpkgsVersion'

"20.03pre207234.ec29bb50bf4"
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77486

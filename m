From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws help does not work. missing groff dependency
Date: Tue, 21 Jun 2016 10:21:48 +0000
Message-ID: <16390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16390
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

AWS cli package is missing the groff dependency
### Steps to reproduce
```
[maarten@maarten-laptop:~/cs/weave/dcos-aws]$ aws help

Could not find executable named "groff"
[maarten@maarten-laptop:~/cs/weave/dcos-aws]$ nix-env -i groff
warning: name collision in input Nix expressions, skipping ‘/home/maarten/.nix-defexpr/channels_root/nixos’
installing ‘groff-1.22.3’
these paths will be fetched (1.16 MiB download, 11.40 MiB unpacked):
  /nix/store/bsvki7pvjb6m15na2ligjpqjda0fgd6i-groff-1.22.3-doc
fetching path ‘/nix/store/bsvki7pvjb6m15na2ligjpqjda0fgd6i-groff-1.22.3-doc’...

*** Downloading ‘https://cache.nixos.org/nar/1hq38v0733zghmv2r4ii9ggcjzvpjgw2dh6p0d9kynyf676kq30j.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/bsvki7pvjb6m15na2ligjpqjda0fgd6i-groff-1.22.3-doc’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1191k  100 1191k    0     0   831k      0  0:00:01  0:00:01 --:--:--  831k

building path(s) ‘/nix/store/2r9kylcq03kmcr5mqkqd6kmf9slmx55w-user-environment’
created 17937 symlinks in user environment

[maarten@maarten-laptop:~/cs/weave/dcos-aws]$ aws help
 -> works fine
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$nixos-version
16.03.616.4ac4b35 (Emu)
```
```
$ nix-channel  --listni
nixos https://nixos.org/channels/nixos-unstable
```
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09pre85363.886c03a`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16390

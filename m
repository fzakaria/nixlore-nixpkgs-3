From: "dredozubov" <dredozubov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2.7-ansible-2.1.0.0 is broken
Date: Mon, 25 Jul 2016 13:27:20 +0000
Message-ID: <17250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17250
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ansible2 build breaks with
```
% nix-env -f "<nixpkgs>" -iA ansible2
installing ‘python2.7-ansible-2.1.0.0’
building path(s) ‘/nix/store/phiah0s6nbhz1l8nhada2qhplwvxa2s0-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/8kj53s8p140ayls4ih156pxvyjgdq62k-python2.7-ansible-v2.0.0.2/bin/ansible’ and ‘/nix/store/8hgldd1rddv0in33s152cs071r4ammjg-python2.7-ansible-2.1.0.0/bin/ansible’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/69ixphi87sx9cbj3js6p7zbgwabxqyzx-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/69ixphi87sx9cbj3js6p7zbgwabxqyzx-user-environment.drv’ failed
```
### Steps to reproduce

`nix-env -f "<nixpkgs>" -iA ansible2`
## Technical details
- System: OS X 10.11.5
- Nix version: 1.11.2
- Nixpkgs version: "16.09pre87131.292bfed"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17250

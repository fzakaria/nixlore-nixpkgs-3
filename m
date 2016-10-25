From: "pmahoney-raise" <pmahoney-raise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: collision between groovy LICENSE openjdk LICENSE
Date: Tue, 25 Oct 2016 21:26:43 +0000
Message-ID: <19872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19872
X-GitHub-Login: pmahoney-raise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There is a conflict installing groovy and openjdk in the same nix profile. The LICENSE file exists at the toplevel; it should probably be located elsewhere for both packages.
### Steps to reproduce
```
$ nix-env -iA nixpkgs.groovy nixpkgs.openjdk
...
collision between ‘/nix/store/mjd2gsnx14q6n05f8fwjk0ry6kms0m40-groovy-2.4.6/LICENSE’ and ‘/nix/store/g26vd7kl13vsfpghs9pks4avrwl8drng-openjdk-7u60b30/LICENSE’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
```
## Technical details
- System: OS X 10.10.5 Yosemite
- Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 17.03pre94294.a057dfc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19872

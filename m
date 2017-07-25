From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Several Openstack packages are broken
Date: Tue, 25 Jul 2017 21:10:42 +0000
Message-ID: <27647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27647
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While updating `dnspython`, I'm experiencing unrelated failures with `neutron`:
```
post-installation fixup
Collecting argparse (from python-keystoneclient==1.8.1)
  Could not find a version that satisfies the requirement argparse (from python-keystoneclient==1.8.1) (from versions: )
No matching distribution found for argparse (from python-keystoneclient==1.8.1)
Requirement already satisfied: pbr>=1.6 in /nix/store/j2q44cicyydn4nbxkqrbrzhvz73fi56w-python2.7-pbr-3.0.1/lib/python2.7/site-packages (from oslo.db==3.0.0)
shrinking RPATHs of ELF executables and libraries in /nix/store/jd6pdalg48yk77q8sy1sv807gjsipfyv-python2.7-networking-hyperv-2015.1.0
Collecting SQLAlchemy<1.1.0,>=0.9.9 (from oslo.db==3.0.0)
Collecting argparse (from cliff==1.15.0)
  Could not find a version that satisfies the requirement argparse (from cliff==1.15.0) (from versions: )
  Could not find a version that satisfies the requirement SQLAlchemy<1.1.0,>=0.9.9 (from oslo.db==3.0.0) (from versions: )
No matching distribution found for argparse (from cliff==1.15.0)
No matching distribution found for SQLAlchemy<1.1.0,>=0.9.9 
```
and `oslo.db`:
```
Collecting SQLAlchemy<1.1.0,>=0.9.9 (from oslo.db==3.0.0)
  Could not find a version that satisfies the requirement SQLAlchemy<1.1.0,>=0.9.9 (from oslo.db==3.0.0) (from versions: )
No matching distribution found for SQLAlchemy<1.1.0,>=0.9.9 (from oslo.db==3.0.0)
builder for ‘/nix/store/aj5g5y96d2kf620cnflhwc40qz6jnr5l-python2.7-oslo.db-3.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/aj5g5y96d2kf620cnflhwc40qz6jnr5l-python2.7-oslo.db-3.0.0.drv’ failed
```
I don't know anything about these packages and would rather spend time updating the packages I care about than fixing these... Do they have maintainers? Should I just go ahead and make PRs and mark these as broken so they don't come up in `nox-review`?

### Steps to reproduce
```
nix-build -A neutron
nix-build -A pythonPackages.oslo-db
```
## Technical details

* System: 17.03.1395.9b948ea439
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27647

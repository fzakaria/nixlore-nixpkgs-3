From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python urllib3 build cripples metadata
Date: Fri, 07 Sep 2018 14:19:51 +0000
Message-ID: <46318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46318
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I noticed, while packaging azure-cli, that Nix' build process "somehow" cripples the dependency metadata of `urllib3` package... that is it removes python_version ranges from "Requires-Dist" entries (causing build of dependencies to fail).

Original metadata entries:
```
Requires-Dist: pyOpenSSL>=0.14,<18.0.0; python_version=="2.6" and extra == 'secure'
Requires-Dist: pyOpenSSL>=0.14; python_version=="2.7" and extra == 'secure'
Requires-Dist: cryptography>=1.3.4; python_version<="2.7" and extra == 'secure'
Requires-Dist: idna>=2.0.0; python_version<="2.7" and extra == 'secure'
Requires-Dist: certifi; extra == 'secure'
Requires-Dist: ipaddress; python_version<="2.7" and extra == 'secure'
Requires-Dist: PySocks>=1.5.6,<2.0,!=1.5.7; extra == 'socks'
```
$ nix-shell -p python36Packages.urllib3
$ grep -e Requires-Dist $buildInputs/lib/python3.6/site-packages/urllib3-1.23.dist-info/METADATA
```
Requires-Dist: pyOpenSSL (>=0.14); extra == 'secure'
Requires-Dist: cryptography (>=1.3.4); extra == 'secure'
Requires-Dist: idna (>=2.0.0); extra == 'secure'
Requires-Dist: certifi; extra == 'secure'
Requires-Dist: ipaddress; extra == 'secure'
Requires-Dist: PySocks (!=1.5.7,<2.0,>=1.5.6); extra == 'socks'
```
This causes problems if another package requires `urllib3[secure]`, say on python 3.6.  Normally that package would not need e.g. `ipaddress`, since it's only needed for python <= 2.7 ... Yet with the check being removed it suddenly depends on `ipaddress` which isn't available on python 3.6  (and doesn't make sense since ipaddress is part of core now)

### Steps to reproduce

Download current urllib3 source package from https://files.pythonhosted.org/packages/3c/d2/dc5471622bd200db1cd9319e02e71bc655e9ea27b8e0ce65fc69de0dac15/urllib3-1.23.tar.gz and see `setup.cfg` in root.

Then
$ nix-shell -p python36Packages.urllib3
$ grep -e Requires-Dist $buildInputs/lib/python3.6/site-packages/urllib3-1.23.dist-info/METADATA

... and see how it is broken

Also, if you'd like to try with a dependent package, try azure-cli branch from https://github.com/stesie/nixpkgs/commits/azure-cli and build `nix-build  -A python36Packages.azure-cli-appservice`.  You need to revert the "urllib3: install from wheel package format" workaround commit before, for it to fail:
```
Collecting ipaddress; extra == "secure" (from urllib3[secure]>=1.18->azure-cli-appservice==0.1.36)
  Could not find a version that satisfies the requirement ipaddress; extra == "secure" (from urllib3[secure]>=1.18->azure-cli-appservice==0.1.36) (from versions: )
No matching distribution found for ipaddress; extra == "secure" (from urllib3[secure]>=1.18->azure-cli-appservice==0.1.36)
```
## Potential fix/workaround

Instead of installing urllib3 from sdist it can be installed from wheel, with patch https://github.com/stesie/nixpkgs/commit/b0db101200f53c8aac22aea6a8d514e9ce3e1559

But I'm unsure if this is a proper fix ... or if there's other packages that are possibly affected by the same problem

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.68, NixOS, 19.03pre151837.ca2ba44cab4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `"nixos-19.03pre151837.ca2ba44cab4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

/cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46318

From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash builtins not working
Date: Fri, 12 May 2017 20:06:07 +0000
Message-ID: <25746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25746
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On my Fedora 25:

$ /nix/store/wsz11sx18n85if6gp50m870rypgavwpd-bash-4.4-p12/bin/bash 
bash: shopt: progcomp: invalid shell option name
bash: shopt: progcomp: invalid shell option name

None of the other built-ins seem to work either, which wreaks havoc in some build scripts that require the bash builtins (for example: neo4j).

This might be related to https://github.com/NixOS/nix/issues/730

### Steps to reproduce

1. install Fedora 25
2. install something in nixpkgs (example: using nix-build).
3. directly start the shell from the nix store, as above


## Technical details

LSB Version:	:core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch
Distributor ID:	Fedora
Description:	Fedora release 25 (Twenty Five)
Release:	25
Codename:	TwentyFive

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25746

From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asynk.py does not work
Date: Thu, 31 Aug 2017 13:35:21 +0000
Message-ID: <28790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28790
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
global name 'vobject' is not defined

### Steps to reproduce

install asynk.py (either with nix-env -iA nixos.asynk or adding it to environment.systemPackages and switching to the configuration)

 creare a profile

`asynk.py --op=create-profile --name testbbcd --user-dir=~/.asynk.cd --db bb cd --folder default default --store <opath-to-bbdb-file> <CardDAV URL> --cduser=<username>`
try to sync
`asynk.py --op=sync --user-dir=~/.asynk.cd --name testbbcd --dry-run`

cc: @DamienCassou

## Technical details

* System: 18.03pre114421.799435b7ca (Impala) (was the same on 17.09)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "18.03pre114421.799435b7ca"
* Sandboxing enabled: build-use-sandbox = true (tried with sandboxing false, still the same)

edit: used template

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28790

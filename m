From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: current marathon 1.4.1 depends on mesos 1.1.1
Date: Thu, 27 Apr 2017 09:31:17 +0000
Message-ID: <25260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25260
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Minimum mesos release for marathon 1.4.1 is mesos 1.1.1, however both master and release-17.03 have mesos 1.1.0.
As a result of deploying that combo, marathon apps are not deployed 'remain in waiting state'

### Steps to reproduce

deploy a mesos cluster, deploy marathon, deploy a marathon app.
it will remain in 'waiting state'

## Technical details

* System: (NixOS: `17.03`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25260

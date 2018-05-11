From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/mesos: fix non-deterministic service and test failure
Date: Fri, 11 May 2018 17:50:12 +0000
Message-ID: <40373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40373
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`nixos/tests/mesos` [failed most of the time on Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.mesos.x86_64-linux/all ). This was caused by two different issues:

1. `mesos-slave.service` failed if `docker.service` wasn't ready due to a missing  `After=` dependency.
2. The nixos test didn't wait for all relevant services and ports to be available before sending requests.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40373
base-commit: 2d4e30ccb028e2d0369460e2b9b3462a89bf954e

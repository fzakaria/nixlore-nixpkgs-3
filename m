From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/statsd: fix non-deterministic failure
Date: Wed, 09 May 2018 10:52:09 +0000
Message-ID: <40214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40214
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test failed sometimes on [Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.statsd.x86_64-linux/all) because the service wasn't ready immediately after starting the systemd unit.

Fixed by waiting for the service to accept a connection.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40214
base-commit: a9cbf62c60ad68a54af0a4c10277af6d5655910b

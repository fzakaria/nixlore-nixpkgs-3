From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/graphite: fix test
Date: Thu, 10 May 2018 21:40:09 +0000
Message-ID: <40304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40304
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test [failed on Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.graphite.x86_64-linux) for different reasons:

- failed deterministically since netcat was switched to libressl version (non-existing option)
- failed non-deterministically before that due to improper timing of the test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40304
base-commit: 938ff5401adc7ae43bd185d8fa610f1fd4f6ead1

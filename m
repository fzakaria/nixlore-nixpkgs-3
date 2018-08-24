From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/matrix-synapse: fix test
Date: Fri, 24 Aug 2018 17:39:33 +0000
Message-ID: <45596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45596
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since `matrix-synapse` was upgraded to 0.33.0,  underscores in server names are rejected by server name validation, causing the test to [fail on hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.matrix-synapse.x86_64-linux/all):
`valueError: Server name 'server_sqlite' contains invalid characters`
Relevant upstream change: https://github.com/matrix-org/synapse/commit/546bc9e28b3d7758c732df8e120639d58d455164

Not sure if this is an upstream bug or a deliberate decision, filed https://github.com/matrix-org/synapse/issues/3759 to check.

Anyway, we can just fix the tests by using server names without underscores.

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45596
base-commit: 64a9aa32ae9a0c73daa64983ea30638bdf244488

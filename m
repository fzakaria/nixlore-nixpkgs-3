From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/morty: fix non-deterministic failure
Date: Wed, 13 Jun 2018 10:18:16 +0000
Message-ID: <41917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41917
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Test failed non-deterministically [on hydra](https://hydra.nixos.org/build/75467376) because of timing issues: the service was started but not yet listening on its port when the request was sent.

Fix: Wait for machine to be fully booted and the port to open.

/cc @leenaars 


###### Things done

- [x] Tested locally

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41917
base-commit: 1e1e853dc2c5898417f4197e4b7e6f0db5fb6150

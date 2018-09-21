From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/hound: fix non-deterministic failure
Date: Fri, 21 Sep 2018 20:37:34 +0000
Message-ID: <47152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47152
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test failed on Hydra [in one recent run](https://hydra.nixos.org/build/81782734) because a request to the server was sent before indexing was finished (or even started?).  Retry the request until it succeeds (or times out).

Relevant for ZHF #45960, please backport.

###### Things done

- [x] test passes in a sandbox on NixOS

---
cc @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47152
base-commit: 3748c250bbf592d2df36efd5c621096783b642e2

From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/novacomd: prevent non-deterministic failure
Date: Tue, 04 Sep 2018 20:53:31 +0000
Message-ID: <46063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46063
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A sporadic test failure [occured on Hydra](https://hydra.nixos.org/build/80798625) when a request was sent to the daemon after the systemd unit was started, but before the daemon was actually listening. Fix by checking for open port first.

cc ZHF #45960 

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---
cc @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46063
base-commit: 98ef33ec74c4792f14175d27241352e270d1b5d7

From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/opensmtpd: prevent non-deterministic failure
Date: Tue, 04 Sep 2018 22:56:45 +0000
Message-ID: <46071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46071
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A sporadic test failure [occured on Hydra](https://hydra.nixos.org/build/80798731) because a request was sent to smtpd after the systemd unit was started, but before the daemon was actually listening. Fix by checking for open ports first.

cc ZHF #45960

###### Things done

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46071
base-commit: a36b861f804e0645fea97f39cc3a09985813938e

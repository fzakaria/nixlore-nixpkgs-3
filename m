From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crystal_0_32: Fix hydra build on 20.03
Date: Tue, 18 Feb 2020 00:00:31 +0000
Message-ID: <80389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80389
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It seems that there might be hydra machines that run an older version of Nix
where https://github.com/NixOS/nix/pull/2878 is not yet included
(unconfirmed)

In addition crystal 0.32.1 has a bug that only occurs when there is no
tty: https://github.com/crystal-lang/crystal/issues/8609

Combining this lead to a crystal build failing: https://hydra.nixos.org/build/113074265

This fixes that probably rather uncommon occurence by applying the
upstream fix for the bug: https://github.com/crystal-lang/crystal/issues/8609

Ping @peterhoeg @manveru @david50407 

Relevant for ZHF https://github.com/NixOS/nixpkgs/issues/80379

###### Things done

- [x] Checked that it still builds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80389
base-commit: 6c6ac9a5c8fe976c44777686b64d68839922cff7

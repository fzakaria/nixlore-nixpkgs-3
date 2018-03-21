From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/atd : remove non-deterministic test of batch command
Date: Wed, 21 Mar 2018 00:09:11 +0000
Message-ID: <37507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37507
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `atd` test usually failed on Hydra and usually succeded on a local machine. What failed was the test of the  `batch` command, which executes jobs when system load is low - rarely happens on Hydra.

Removed this non-deterministic test case.

/cc ZHF #36453
/cc maintainer @bjornfor 

###### Things done

Manually tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37507
base-commit: 1c810f5f834e5356be5dea9ae032348dc56fe196

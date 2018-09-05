From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] statsd: mark broken, disable nixos test
Date: Wed, 05 Sep 2018 12:51:58 +0000
Message-ID: <46097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46097
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It's broken with node v8 and the upstream project is dead (last commit Nov. 2016), see #45946 and https://github.com/etsy/statsd/issues/646, so mark it broken and disable the NixOS test.

Alternatives considered (but decided against): 

- revert to node v6 ? Not worth the work and overhead for a dead project.
- drop it completely: Not yet, because some other nixos modules seem to reference the term `statsd`, and we need time to figure out whether they actually  depend on our `statsd` package/module.

Needs backporting ZHF #45960 

closes #45946

---
cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46097
base-commit: 25cad43f85ae4b956bf4839d2b6c4b2a7ee06092

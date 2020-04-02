From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] nixos/moinmoin: fix maintainer reference
Date: Thu, 02 Apr 2020 15:09:23 +0000
Message-ID: <84114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84114
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #84103.

----

Due to a race condition in PR review the moinmoin module refers to my IRC nick which is not what is in maintainers.nix. cc @Infinisil

##### Motivation for this change
```
02:31 <infinisil> > :p nixos.config.meta.maintainers
02:31 <nix-build> undefined variable 'b42' at /var/lib/nixbot/nixpkgs/master/repo/nixos/modules/services/web-apps/moinmoin.nix:302:46
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84114
base-commit: c9f15e246e4f7df93d8695c14498c2cabe6336b6

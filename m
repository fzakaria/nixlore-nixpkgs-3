From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/moinmoin: fix maintainer reference
Date: Thu, 02 Apr 2020 11:53:43 +0000
Message-ID: <84103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84103
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to a race condition in PR review the moinmoin module refers to my IRC nick which is not what is in maintainers.nix. cc @Infinisil

##### Motivation for this change
```
02:31 <infinisil> > :p nixos.config.meta.maintainers
02:31 <nix-build> undefined variable 'b42' at /var/lib/nixbot/nixpkgs/master/repo/nixos/modules/services/web-apps/moinmoin.nix:302:46
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84103
base-commit: be8514864dd7d40fa09ce3f62399dda7c741fa93

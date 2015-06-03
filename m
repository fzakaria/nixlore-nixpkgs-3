From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Huge performance regression in NixOS evaluation
Date: Wed, 03 Jun 2015 09:07:39 +0000
Message-ID: <8152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8152
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluating my NixOS configuration on 14.12 takes 1.0s:
```
$ command time nix-instantiate '<nixpkgs/nixos>' -A system --dry-run
...
1.04user 0.12system 0:01.17elapsed 99%CPU (0avgtext+0avgdata 283080maxresident)k
```
But on current master it takes 2.7s and much more memory:
```
$ command time nix-instantiate nixos -A system --dry-run
...
2.75user 0.16system 0:02.91elapsed 100%CPU (0avgtext+0avgdata 473772maxresident)k
```
This is a release blocker. This kind of performance regression is bad enough for a single system, but for (say) NixOps evaluations of many machines it would be really bad.

To reproduce: evaluating `nixos/tests/kde4.nix` gives an even worse regression, going from 0.79s to 2.52s.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8152

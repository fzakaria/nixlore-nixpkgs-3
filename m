From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/trunk-combined fails to evaluate
Date: Fri, 14 Jul 2017 11:42:46 +0000
Message-ID: <27381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27381
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors

```
hydra-eval-jobs returned signal 6:
Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS
```

According to http://hydra.nixos.org/job/nixpkgs/trunk/metrics#tabs-charts, there are two diffs related to stdenv changes that decrease performance:

- http://hydra.nixos.org/api/scmdiff?type=git&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&branch=&rev1=0f2db06540bac596ac47816b76c189f4715c8ea5&rev2=3abfc161f947fd3487a2ff65a0fdf24415df3505
- http://hydra.nixos.org/api/scmdiff?uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&type=git&rev2=dc9f69c260139c23fa4944826acc3d46ef1a3237&rev1=e10e3c1d1aaa8d4ba15468d0351af370a663cbc9&branch=

cc @edolstra @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27381

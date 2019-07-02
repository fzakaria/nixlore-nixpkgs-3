From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.deap: 1.2.2 -> 1.3.0
Date: Tue, 02 Jul 2019 15:46:40 +0000
Message-ID: <64129.r256985697@nixpkgs.nixlore.dev>
In-Reply-To: <64129@nixpkgs.nixlore.dev>
References: <64129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64129#pullrequestreview-256985697
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-review pr 64129` fails,
but the package it breaks is already broken on master

```
builder for '/nix/store/mvj1sdmiasb9ylqk3j4jcwy2rmcx7gvl-python3.7-sklearn-deap-0.2.2.drv' failed with exit code 1; last 10 log lines:
  5     23      2               2               2       0
  6     25      1.98736         1.36788         2       0.0884969
  7     27      1.98736         1.36788         2       0.0884969
  8     30      1.98            1               2       0.14
  9     28      1.98736         1.36788         2       0.0884969
  10    30      1.93679         1.36788         2       0.189636
  Best individual is: {'x': 0.0, 'y': 0.0, 'z': True}
  with fitness: 2.0
  Score Results:
  (({'x': -1.0, 'y': 1.0, 'z': True}, 1.1353352832366128), ({'x': 0.0, 'y': 1.0, 'z': True}, 2.0), ({'x': 1.0, 'y': 0.0, 'z': True}, 0.36787944117144233), ({'x': 1.0, 'y': -1.0, 'z': True}, 1.1353352832366128), ({'x': 1.0, 'y': 1.0, 'z': True}, 1.3678794411714423), ({'x': 0.0, 'y': 0.0, 'z': False}, 2.0), ({'x': -1.0, 'y': 1.0, 'z': False}, 0.1353352832366127), ({'x': 0.0, 'y': 0.0, 'z': True}, 2.0), ({'x': 0.0, 'y': -1.0, 'z': True}, 1.3678794411714423), ({'x': -1.0, 'y': -1.0, 'z': True}, 1.1353352832366128), ({'x': -1.0, 'y': 0.0, 'z': True}, 2.0))
cannot build derivation '/nix/store/y65b1vayih8qc4wyp0cmmx0zli66kr2f-env.drv': 1 dependencies couldn't be built
[4 built (1 failed), 5 copied (56.8 MiB), 10.0 MiB DL]
error: build of '/nix/store/y65b1vayih8qc4wyp0cmmx0zli66kr2f-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64129
1 package failed to build:
python37Packages.sklearn-deap
```

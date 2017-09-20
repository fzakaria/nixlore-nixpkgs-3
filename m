From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Wed, 20 Sep 2017 11:54:27 +0000
Message-ID: <27394.c330828760@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-330828760
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here are some totally bogus benchmarks to see if I slowed things down a lot:

master:
```
nix-instantiate ./nixos/tests/*.nix  23.40s user 0.59s system 132% cpu 18.070 total
nix-instantiate ./nixos/tests/*.nix  24.51s user 0.61s system 146% cpu 17.193 total
nix-instantiate ./nixos/tests/*.nix  24.44s user 0.57s system 147% cpu 17.006 total
note: discarding 10% highest outliers
maximum RSS:        median = 1395356.0000  mean = 1395950.2222  stddev =  66714.8549  min = 1272640.0000  max = 1488616.0000
soft page faults:   median = 354453.0000  mean = 354176.4444  stddev =  17868.0051  min = 321877.0000  max = 377749.0000
system CPU time:    median =      0.5580  mean =      0.5607  stddev =      0.0273  min =      0.5220  max =      0.6100
user CPU time:      median =     17.0440  mean =     17.0872  stddev =      0.7512  min =     16.2310  max =     18.0400
elapsed time:       median =     19.0006  mean =     19.0188  stddev =      0.7837  min =     18.1093  max =     20.0029

```

this branch:
```
nix-instantiate ./nixos/tests/*.nix  25.18s user 0.83s system 123% cpu 21.044 total
nix-instantiate ./nixos/tests/*.nix  25.37s user 0.54s system 153% cpu 16.854 total
nix-instantiate ./nixos/tests/*.nix  24.65s user 0.54s system 150% cpu 16.760 total
nix-instantiate ./nixos/tests/*.nix  23.96s user 0.60s system 150% cpu 16.337 total

note: discarding 10% highest outliers
maximum RSS:        median = 1416476.0000  mean = 1412738.6667  stddev =  59387.1624  min = 1344740.0000  max = 1529156.0000
soft page faults:   median = 358098.0000  mean = 359371.6667  stddev =  13884.1354  min = 339940.0000  max = 387896.0000
system CPU time:    median =      0.5700  mean =      0.5689  stddev =      0.0291  min =      0.5110  max =      0.6040
user CPU time:      median =     17.1010  mean =     16.9808  stddev =      0.6232  min =     16.0450  max =     17.6820
elapsed time:       median =     19.0186  mean =     18.8907  stddev =      0.6469  min =     17.8797  max =     19.6176

```

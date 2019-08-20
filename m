From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.cachy: 0.2.0 -> 0.3.0
Date: Tue, 20 Aug 2019 21:12:38 +0000
Message-ID: <67043.r277443552@nixpkgs.nixlore.dev>
In-Reply-To: <67043@nixpkgs.nixlore.dev>
References: <67043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67043#pullrequestreview-277443552
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes a regression in the poetry package
```
[3 built (2 failed), 28 copied (6.9 MiB), 1.5 MiB DL]
error: build of '/nix/store/qvxif34lzs4k0hhxib5kmdp8db6xzn3k-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/67043
2 package failed to build:
poetry python27Packages.poetry

2 package were build:
python27Packages.cachy python37Packages.cachy
```
```
    ERROR: Could not find a version that satisfies the requirement cachy<0.3,>=0.2 (from poetry==0.12.17) (from versions: none)
  ERROR: No matching distribution found for cachy<0.3,>=0.2 (from poetry==0.12.17)
```

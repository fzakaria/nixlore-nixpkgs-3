From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plume: init at 0.4.0-alpha-4
Date: Wed, 13 Jan 2021 18:36:32 +0000
Message-ID: <84088.c759639921@nixpkgs.nixlore.dev>
In-Reply-To: <84088@nixpkgs.nixlore.dev>
References: <84088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84088#issuecomment-759639921
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it still does not build:

```
++ env CC_x86_64-unknown-linux-gnu=/nix/store/d2fqghv083a8q7j8sjb2m5q6i840h691-gcc-wrapper-10.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/d2fqghv083a8q7j8sjb2m5q6i840h691-gcc-wrapper-10.2.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/d2fqghv083a8q7j8sjb2m5q6i840h691-gcc-wrapper-10.2.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/d2fqghv083a8q7j8sjb2m5q6i840h691-gcc-wrapper-10.2.0/bin/c++ cargo build -j 8 --release --target x86_64-unknown-linux-gnu --frozen
error: failed to select a version for `conv`.
    ... required by package `chomp v0.3.1`
    ... which is depended on by `guid-create v0.1.1`
    ... which is depended on by `plume v0.6.0 (/build/source)`
versions that meet the requirements `=0.3.3` are: 0.3.3

the package `chomp` depends on `conv`, with features: `std` but `conv` does not have these features.
```

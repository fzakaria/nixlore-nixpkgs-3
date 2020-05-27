From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plume: init at 0.4.0-alpha-4
Date: Wed, 27 May 2020 09:49:21 +0000
Message-ID: <84088.c634553108@nixpkgs.nixlore.dev>
In-Reply-To: <84088@nixpkgs.nixlore.dev>
References: <84088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84088#issuecomment-634553108
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> :b plume
builder for '/nix/store/1x93yfq585p5wq6pljw8fycd77m6fc7d-plume-0.4.0-alpha-4.drv' failed with exit code 101; last 10 log lines:
  error: failed to select a version for `conv`.
      ... required by package `chomp v0.3.1`
      ... which is depended on by `guid-create v0.1.1`
      ... which is depended on by `plume v0.4.0 (/build/source)`
  versions that meet the requirements `= 0.3.3` are: 0.3.3

  the package `chomp` depends on `conv`, with features: `std` but `conv` does
not have these features.


  failed to select a version for `conv` which could resolve this conflict
[2 built (1 failed), 73 copied (1055.4 MiB), 286.9 MiB DL]
error: build of '/nix/store/1x93yfq585p5wq6pljw8fycd77m6fc7d-plume-0.4.0-alpha-4.drv' failed
``` 

I have no clue about the Rust ecosystem. Does that say a dependency is missing?

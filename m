From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-2.2 breaks the metrics job (eg. in trunk)
Date: Sat, 12 Jan 2019 23:06:27 +0000
Message-ID: <53858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53858
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`NIX_SHOW_STATS` now results in [json output](https://nixos.org/nix/manual/#ssec-relnotes-2.2):
> The evaluator now prints profiling statistics (enabled via the NIX_SHOW_STATS and NIX_COUNT_CALLS environment variables) in JSON format.

This breaks the [metrics](https://hydra.nixos.org/build/87134700) job, as it assumes the old format:
https://github.com/NixOS/nixpkgs/blob/6ca8443c3be92457ecd4f81532687f99281cbcae/pkgs/top-level/metrics.nix#L22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53858

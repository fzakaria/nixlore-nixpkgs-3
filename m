From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: introduce mkTerraformProvider
Date: Thu, 07 Mar 2019 15:30:24 +0000
Message-ID: <57026.c470571471@nixpkgs.nixlore.dev>
In-Reply-To: <57026@nixpkgs.nixlore.dev>
References: <57026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57026#issuecomment-470571471
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `./maintainers/scripts/eval-release.sh` locally leads to the same error :/

Marking the new function to not be recursed into should probably fix this.

For future reference the error:
```
./maintainers/scripts/eval-release.sh
You may set VERBOSE=1 to see debug output or to any other non-empty string to make this script completely silent
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
error: while evaluating anonymous function at /home/andi/dev/nixos/nixpkgs-57026/maintainers/scripts/eval-release.nix:21:25, called from undefined position:
while evaluating anonymous function at /home/andi/dev/nixos/nixpkgs-57026/maintainers/scripts/eval-release.nix:7:76, called from /home/andi/dev/nixos/nixpkgs-57026/maintainers/scripts/eval-release.nix:21:56:
while evaluating 'recurse' at /home/andi/dev/nixos/nixpkgs-57026/maintainers/scripts/eval-release.nix:13:19, called
from /home/andi/dev/nixos/nixpkgs-57026/maintainers/scripts/eval-release.nix:21:69:
while evaluating anonymous function at /home/andi/dev/nixos/nixpkgs-57026/pkgs/top-level/release-lib.nix:121:6, called from /home/andi/dev/nixos/nixpkgs-57026/lib/attrsets.nix:292:43:
while evaluating 'hydraJob' at /home/andi/dev/nixos/nixpkgs-57026/lib/customisation.nix:157:14, called from /home/andi/dev/nixos/nixpkgs-57026/pkgs/top-level/release-lib.nix:121:14:
while evaluating the attribute 'drvPath' at /home/andi/dev/nixos/nixpkgs-57026/lib/customisation.nix:174:13:
while evaluating the attribute 'drvPath' at /home/andi/dev/nixos/nixpkgs-57026/lib/customisation.nix:141:13:
while evaluating the attribute 'buildCommand' of the derivation 'terraform-0.11.11' at /home/andi/dev/nixos/nixpkgs-57026/pkgs/applications/networking/cluster/terraform/default.nix:74:34:
while evaluating the attribute 'passAsFile' of the derivation 'tf-plugin-env' at /home/andi/dev/nixos/nixpkgs-57026/pkgs/build-support/trivial-builders.nix:7:14:
cannot convert a function to JSON
```

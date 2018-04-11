From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-copy-closure invoked by nixops runs out of memory (OOM) on low mem systems
Date: Wed, 11 Apr 2018 20:31:10 +0000
Message-ID: <38808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38808
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run `nixops deploy`, some of my smaller systems (1GB ram VPSes) fail because the `nix-copy-closure` step runs out of memory. I've monitored the process and it indeed does consume over a GB while working. Adding some swap lets me work around the issue.

I didn't have this problem ever, using the master branch a month or two ago. Why daes `nix-copy-closure` suddenly consume so much memory? Why does it do so without considering maybe backing off or having a setting to limit its allocations. Is this a simple unintended regression? I can't understand why it would even need this much; it should be buffering compressed streams to disk, then unpacking them. That takes almost no memory.


### Steps to reproduce
1. Have low mem system (1GB or less, with no swap)
2. Do a big `nix-copy-closure --use-substitutes` onto it


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.28, NixOS, 18.09.git.50dad060420 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: (master)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38808

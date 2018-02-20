From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callCabal2nix doesn't seem to work with recent Hydra / restricted eval mode
Date: Tue, 20 Feb 2018 00:37:30 +0000
Message-ID: <35207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35207
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We updated our NixOS machine that runs Hydra recently, and all of our jobs that use `callCabal2nix` started failing with an error about accessing store paths in restricted mode.

### Steps to reproduce

As far as I can tell: use `callCabal2nix` in a job that is being run by Hydra.  

I asked about this on IRC and it seems to be a known problem with the intersection of `callCabal2nix` and Hydra, although I can't find an open issue about it at the moment.

## Technical details

The error looks like this in the logs:
```
hydra-eval-jobs returned exit code 1:
error: access to path '/nix/store/lzb72kqip2q3g5dnx32m0sfpcz1wzd8j-cabal2nix-hedgehog' is forbidden in restricted mode
(use '--show-trace' to show detailed location information)
```
and turns up as an evaluation error on the jobsets page.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35207

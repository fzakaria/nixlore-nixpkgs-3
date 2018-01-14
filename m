From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC][Fun] Prototype Nix 1.12 fetchFromGitHubWithUpdater
Date: Sun, 14 Jan 2018 03:32:35 +0000
Message-ID: <33848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33848
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

We needed another of these, right?

I was exploring using the `update.nix` approach for helping automate checking for github releases,
and here's what I came up with.  It can certainly be improved but I like it so thought I'd share :).

So there are a number of quirks:
* Requires 1.12
* (Ab)uses 1.12 goodness to pull github release information into a nix expression,
filters and sorts it, and outputs the latest release.
* Uses unauthenticated github API so can trigger rate-limiting per-IP if used too much
* The "update script" generated is a constant, but will be changed once the cached github response expires (or you run with `--option tarball-ttl 0`)
* The implementation needs to go somewhere else, but wasn't clear where it belonged so it's in an obviously bad place for now :).

It seems to work surprisingly well considering I'm mostly just pointing Nix at GitHub's API :grin:.

cc https://github.com/NixOS/nixpkgs/pull/21734

## Let me see!

* [Here's the implementation](https://github.com/dtzWill/nixpkgs/blob/41f3db8a19daf97be60300663c15a9ef6b1a0eb8/pkgs/applications/audio/radiotray-ng/update.nix)
*  [branch using it for a few of my projects](https://github.com/dtzWill/nixpkgs/tree/experimental/updater).


### V2

Updates when script is executed, still mostly nix

* [Implementation glue](https://github.com/dtzWill/nixpkgs/blob/3f1853c0d9a1033fd69631ffbd38ffff5b946358/pkgs/applications/audio/radiotray-ng/update.nix)
* [Actual update checking](https://github.com/dtzWill/nixpkgs/blob/3f1853c0d9a1033fd69631ffbd38ffff5b946358/pkgs/applications/audio/radiotray-ng/update-check.nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33848

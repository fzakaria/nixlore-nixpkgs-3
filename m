From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix fails when Cabal 2.4 wildcard paths feature is used
Date: Tue, 02 Jul 2019 20:04:16 +0000
Message-ID: <64173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64173
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nix fails when Cabal 2.4 wildcard paths feature is used. The feature allows us to use `**` in paths when we specify collections of e.g. data files. Instead of respecting that, current nixpgks creates a directory literally called `**` and so install phase fails because of that.

### Steps to reproduce

Clone this branch of Ormolu:

https://github.com/tweag/ormolu/pull/149

where I try to make use of the feature.

Then just do `nix-build`.

The failure is also visible in respective Circle CI logs here:

https://circleci.com/gh/tweag/ormolu/535?utm_campaign=vcs-integration-link&utm_medium=referral&utm_source=github-checks-link

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.git.f52505f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6631_e58a7144`
 - channels(mark): `"nixos-18.09.2337.5d972dd2c94"`
 - nixpkgs: `/home/mark/nixpkgs`

(I don't believe the info has any significance in this case.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64173

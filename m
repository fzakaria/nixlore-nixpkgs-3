From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Thu, 05 Dec 2019 05:20:22 +0000
Message-ID: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
All these changes are there to allow NixOS to be used as submodule, which I'm doing tests with right now. This will allow things like:
- Not having O(n²) evaluation time for n interdependent machines like in nixops (Edit: I'm actually unsure now if that would be fixed with this)
- Writing modules that span multiple machines without problems

Ping @Profpatsch @rycee @kreisys @nbp @edolstra @oxij @danbst @roberth

Best reviewed commit by commit

###### Things done

- [x] Write documentation on `submoduleWith`
- [x] Find a better name than `fullSubmodule` -> Now named `submoduleWith`
- [x] Find a better argument name for `configDefault` -> Now named `shorthandOnlyDefinesConfig`
- [x] write a comment for what `shorthandOnlyDefinesConfig` does -> It's in the docs
- [x] Run lib tests successfully
- [x] Maybe add some new lib tests
  - [x] <s>For idempotent `unifyModuleSyntax`</s> Nothing needs this behavior directly, so no tests necessary
  - [x] For `submoduleWith`
  - [x] For submodules with paths as modules
- [x] Made sure evaluation perf doesn't get worse (if at all it should get better hopefully) -> Indeed, evaluating the `tested` set gives smaller numbers for all values
- [x] <s>Maybe deprecate `packSubmodule` and `unpackSubmodule` instead of removing, though they very very likely aren't used in the wild, so probably not worth keeping them around</s> Removing them seems fine, it's really just an artifact from the module system implementation, there never should've been a need to expose this anyways.
- [x] Made sure the `tested` set evaluates still
- [x] Made sure that this change doesn't introduce weird derivation changes (specifically the commit about submodule packing) -> It *does*, but nothing significant, only value ordering in lists for the same priority, which is arbitrary anyways

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75031
base-commit: ff882242ea70502696b551c7c9bfb933a250c60f

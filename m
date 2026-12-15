From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Refactor common writing code into writeImageStream
Date: Tue, 15 Dec 2026 22:19:14 +0000
Message-ID: <453923.c7751719520@nixpkgs.nixlore.dev>
In-Reply-To: <453923@nixpkgs.nixlore.dev>
References: <453923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453923#issuecomment-7751719520
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Rebased onto current master and fixed several issues:

* Exported `writeImageStream` from `dockerTools` - added it to the public `dockerTools` attrset introduced in [`8bc7183610ad` (dockerTools: use lib-style publicattrset)](https://github.com/NixOS/nixpkgs/commit/8bc7183610ad).
* Made name optional on `writeImageStream` - defaults to `stream.imageName` and is passed to `compressorForImage` (fixing the documented examples that omit name).
* Preserved `buildNixShellImage` store-path naming - passes name = args.name or `"${drv.name}-env"` instead of `drv.name`, keeping backwards-compatible `*-env.tar.*` names and honouring custom name overrides.
* Set `passthru.isExe = false` on `writeImageStream` output - prevents tarball derivations from inheriting `isExe = true` from `stream.passthru`.
* Fixed manual structure & examples in `doc/build-helpers/images/dockertools.section.md`:
    * Moved `## writeImageStream` after `streamNixShellImage`'s `### Examples` section (previously it split `streamNixShellImage`'s inputs from its examples).
    * Documented the optional name input, optional meta default (`{ })`, stream derivation expectations, and `passthru` propagation (`isExe = false`).
    * Updated the `writeImageStream` examples to use `mkShell { packages = [ hello ]; }` since `hello` now enables `__structuredAttrs` (which `streamNixShellImage` rejects).
    * Dropped the "allows you to retrieve" phrasing to match tree-wide doc cleanup ([1710013e1b59](https://github.com/NixOS/nixpkgs/commit/1710013e1b59)).

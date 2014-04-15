From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/40] Preview: deterministic build
Date: Tue, 15 Apr 2014 14:02:10 +0000
Message-ID: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a set of changes that makes the system_tarball_pc derivation deterministic.

Stdenv bootstrap:
- The stdenvs created during bootstrap are numbered to make it easier to debug/understand
- BUG:  for the bootstrap stdenvs, binutils was after the bootstrap binaries in path.
- Deterministic archives are enabled early during bootstrapping of stdenvs.

Stdenv builder:
- The generic builder depends on libfaketime. _libfaketime needs a home_.  libfaketime is currently distributed through github, that that does not work during bootstrap when SSL is not available.  It should be moved to tarballs.nixos.org.
- Feature: Setting useFakeTime fixes the time during builds.  This can break builds, but is easy to manage compared to patching.  Additional environment variables are available for configuring libfaketime.
- Feature: A fake "date" utility is prepended to the path
- Check:  The build directory (/tmp/nix-build-foo-x.y.z) is not allowed to appear in artifacts ($out) to avoid non-deterministic output.

Gcc:
- Gcc by default now defines **DATE** and **TIME** to be (time_t)0.
- TODO: -frandom-seed is not set.  This is relevant for c++ code.
- PGO is turned off for gcc. _Note:_ there is no consensus on doing this as it reduces compilation performance.

Various changes:
- The xsltproc utility creates random identifiers.  A post-processing stage using perl was added to the nixos manual.  This could be generalized.
- All uses of 'gzip -9' has been replaced with 'gzip -9n'.
- Added options to cpio for default uid/gid, and default mtime for tar.
- File lists are sorted before being added to cpio/tar.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2281
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0

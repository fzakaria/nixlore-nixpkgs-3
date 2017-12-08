From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Intel Parallel Studio stdenv
Date: Fri, 08 Dec 2017 03:54:09 +0000
Message-ID: <32434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32434
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal to add a stdenv which makes available the Intel Parallel Studio (Intel C++ compiler, etc.).  The stdenv would be wrapped with a lambda that accepts a parallel studio license file.  This would be repackaged binaries, not built from source. The binaries would be downloaded from https://software.intel.com/en-us/parallel-studio-xe/choose-download/free-trial-cluster-linux-fortran

A downside is that the result of this can't be stored in the nixos.org binary cache, since the install will need to be generated uniquely for each user using their license. I don't think this will be too much of a big deal though, since it's more or less a one-time thing.

I'm guessing this could be exposed as iccStdenv?

**Task List**

- [ ] Installer runs, accepts license file, outputs all the files as part of the install, everything patched
- [ ] Wrap the base package with ccWrapper to produce a functional compiler toolchain
- [ ] ICC stdenv which incorporates the wrapped toolchain
- [ ] ICC stdenv function merged into nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32434

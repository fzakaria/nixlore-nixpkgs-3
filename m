From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Cleanup all-packages.nix
Date: Sun, 06 May 2018 20:42:05 +0000
Message-ID: <40047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40047
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is another go at cleaning up all-packages.nix. This adds a few more sections to the top for `special' attributes to help us with organization.

Here is the full list:
- Standard environment tools - common tools provided by stdenv
- Toolchains - compilers provided by different stdenvs
  - GCC
  - LLVM
- Standard C libraries - libc used by different stdenvs
  - Glibc
  - Musl
- Operating systems - OS specific packages (each now has their own file)
- Compatibility layers - ‘meta’ packages that depend on the host platform

Note that there are a bunch of changes waiting in staging. I will wait on those merging back into master before merging this because of the many conflicts it will cause.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40047
base-commit: 7499e4a5b917227696b7292ae1bd728d6b1978b0

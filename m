From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: Use a patched QEMU for testing
Date: Thu, 17 Nov 2016 16:31:32 +0000
Message-ID: <20500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20500
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our NixOS test runner is using `virtio` to make the store available to the VMs within the test. Since NixOS/nix@5e51ffb1c265e16486fcdd888ce4a04db9e5552b we now build with user namespaces and we have a mapping from the uid/gid of the current build user to a uid/gid within the newly created user namespace. In NixOS/nix#1131 this is going to be 0/0 again but even using 1000/100 before (in NixOS/nix@ff0c0b645cc1448959126185bb2fafe41cf0bddf) doesn't avoid the following problem.

So the problem here is that the bind-mounted file systems within the build process will have a different uid/gid mapping and this in turn leads to test failures like these:

 * https://headcounter.org/hydra/build/1436479/nixlog/3/raw
 * https://headcounter.org/hydra/build/1454600/nixlog/1/raw

What happens here is that the programs tested here (`sudo` and `cups`) are doing strict permission checks and bail out because the paths that are mounted within the builder sandbox now have uid/gid 65534 and thus don't match with the user that the process is running (uid/gid 0) as.

From the perspective of namespacing this makes sense, because the uid 0 within the user namespace isn't the same as uid 0 from the upper namespace.

Right now it seems that the official Hydra doesn't yet run with a recent enough Nix version to be hitting this problem, but it will eventually get there as well.

So the following options come in mind to address this:

  * Patch programs like `sudo` and `cups` to not do restrictive checks on paths within the Nix store.
  * Use something like `bindfs` to override the uid/gid (very slow, because it's implemented as FUSE).
  * Prevent the Nix builder from creating user namespaces on a selective basis (this however also prevents relocated stores).
  * Patch qemu to always report uid 0 and gid 0 to the VM on `stat()`.

With this PR I've chosen the latter, because it's the most generic and least invasive approach. However we still need to fix build failures of some programs (for example go's tests fail because of this https://headcounter.org/hydra/build/1455527/nixlog/1/raw, but I haven't looked into it in detail yet).

Cc: @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20500
base-commit: 081686078535912a07a35f7853511da2c04f61e7

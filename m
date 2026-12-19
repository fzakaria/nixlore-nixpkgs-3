From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewindvm: init at 0.20.0
Date: Sat, 19 Dec 2026 00:18:20 +0000
Message-ID: <604425.r6420195446@nixpkgs.nixlore.dev>
In-Reply-To: <604425@nixpkgs.nixlore.dev>
References: <604425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604425#pullrequestreview-6420195446
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build the guest kernel with `linuxManualConfig` to avoid a second kernel builder. It does not work for this: `build.nix` builds from `$dev/lib/modules/<version>/source`, that path goes into the DWARF, and so the build IDs in `vmlinux` change with the output path. Two builds that differ only in `pname` give different `vmlinux` files, even with your `NIX_*` overrides. So a standalone derivation is fine, but please change the comment at the top of `kernel.nix` to give this reason. The "thousands of modules" reason is not correct: `u-root.kernel-amd64` builds a kernel without modules with `linuxManualConfig`.

Some things that would make `kernel.nix` smaller, mostly on the upstream side:

- Ship a `series` file in `guest/linux` and apply it in `postPatch`, so nixpkgs does not copy the patch list.
- Move the config merge and check into a script in `guest/linux` that the flake and nixpkgs both call.
- Replace the `NIX_*FLAGS` check in `buildPhase` with a `passthru.tests` entry that builds with two `pname`s and compares `vmlinux`. That would have found the DWARF problem above.
- Is the source overlay in `postFixup` needed here, or is plain `separateDebugInfo` enough?

7.2 is EOL. Is there a plan to move to 6.18 LTS, so `src` can come from `linux_6_18.src`?

`kernel.debug` is not in the closure and is not a Hydra job, so I am not sure cache.nixos.org will have it. If it does not, the first `rewind gdb` builds the kernel locally.

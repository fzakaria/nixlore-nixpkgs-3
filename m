From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/etc-overlay: implement the (re)mount logic in rust in nixos-init and improve mutable state behaviour
Date: Fri, 19 Jun 2026 16:22:29 +0000
Message-ID: <533343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533343
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260619162229.NnDfV298esOIKmsLQPd68iSPj8kqvh-RE2mwGC6gpmI@z>

## Things done

Rewrite the overlay /etc mounting logic in Rust as part of nixos-init, replacing the existing bash implementation.
Because:
1. Using the linux mount API directly is much simpler than going through the util-linux wrappers from shell
1. On recent kernels we can mount the erofs metadata image directly from a file, without setting up a loop device
1. No more temporary mount points to create and clean up. The new mount API lets us build the overlay as a detached mount held by an fd, which is cleaned up automatically if we crash, and then move it into place in one step
1. No need for the standalone mount_beneath C wrapper, we set the mount flags directly
1. Once the activation script is gone, this can run directly from `nixos-init activate`

This also fixes the mutable overlay switch logic.
Previously, switching between generations reused the live upperdir and combined it with a new lowerdir.
The kernel warns about this because sharing the upperdir of a mounted overlayfs is undefined behaviour, and the upperdir state can get out of sync with the lowerdir.
We also touched the live upperdir in place, so a crash mid-switch could leave it in a half-cleaned state.

In practice this meant that once a managed /etc file or directory was deleted or modified at runtime, overlayfs left whiteouts, opaque markers, or copied-up files in the upperdir that kept shadowing the declaratively managed version across rebuilds, with no practical way for a user to get back to it or even see what happened (see for instance #505475).
The old cleanup only handled the opaque case.

The new behaviour on live switch:
1. Take a hardlink snapshot of the upperdir
1. Reconcile the snapshot against the new lowerdir: remove whiteouts, opaque markers, and copied-up files that shadow nixos-managed entries
1. Mount the new overlay against the snapshot, slide it beneath the current /etc, and detach the old mount
1. Swap the old and new upperdirs using RENAME_EXCHANGE and delete the old ones.

A crash at any point leaves the original upperdir untouched.
In initrd we keep reconciling in place since nothing has the upperdir mounted at that point.

Fixes #505475

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533343
base-commit: bf0ab7a8533f53e6cf5d6867ba9d1303b506cc04

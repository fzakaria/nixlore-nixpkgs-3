From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] immich: 3.4.3 -> 4.0.0
Date: Wed, 16 Dec 2026 19:15:22 +0000
Message-ID: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216191522.pasRlpRQZ7iI2bHjLLt4UivFcsRagvCwzo3jTAZK47M@z>

Release notes and migration guide:
https://immich.app/blog/v4.0.0-release
https://immich.app/blog/v4-migration

https://github.com/immich-app/immich/releases/tag/v4.0.0

Relevant changes:
- There is a new rust module in the `native` directory that is shared between the server and mobile app
- `sharp` is no longer used, and instead the rust module uses vips directly
- I didn't make any changes (yet?) to how we handle the config now that layered configuration exists. Perhaps we can force certain options such as disabling the update checker even when no declarative configuration is given.
- The FUTO backups sdk depends on `better-sqlite3`, but only to migrate state from previous versions. The version in immich uses pglite instead. I disabled `better-sqlite3`'s build script since it was failing and sqlite will never be needed at runtime.
- Upstream has also migrated to the https://github.com/pgsty/vchord fork. We don't have to migrate yet, but I'll be doing that in a separate PR too. Previous discussion: https://github.com/NixOS/nixpkgs/pull/591118#issuecomment-7086361318

~~Builds and tests pass, but I will do some manual testing before the final release too. I'm seeing some 404s on the tests that I'm not sure are normal, but I might be misremembering.~~ Tested manually, everything seems fine. Didn't test passkeys.

Pinging immich maintainers since this is still a draft (waiting for final release), as to avoid duplicate work:
@dotlambda @jvanbruegge @Scrumplex @titaniumtown

Like with Immich 3, I don't think this should be backported, but we will see if the v4 mobile app will break with the v3 server.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603364
base-commit: 17bae01a1a1b61f05e5752b555f9b16707e34467

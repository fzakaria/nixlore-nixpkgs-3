From: "guicybercode" <guicybercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quodlibet: skip the python metadata check for the variant pnames
Date: Tue, 29 Dec 2026 22:31:22 +0000
Message-ID: <609177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609177
X-GitHub-Login: guicybercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`quodlibet-full` and the other quodlibet variants (from `pkgs/top-level/all-packages.nix`: `quodlibet-full`, `quodlibet-xine`, `quodlibet-xine-full`, `quodlibet-without-gst-plugins`) pass `tag` and append it to `pname` (`pname = "quodlibet${tag}"`), while the Python distribution is called `quodlibet`. `pythonMetadataCheckPhase` retrieves the metadata by `$pname`, so the variant builds fail with:

```
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for quodlibet-full
```

Set `dontCheckPythonMetadata = tag != "";` for the variants, following the other packages with variant pnames (`asciidoc`, `copyparty`). The metadata check still runs for the base package.

Verification (on the PR base 23afa8522):

- `nix-build -A quodlibet-full --no-out-link` succeeds -> `/nix/store/2ak29a0nail4kmk2z3p61pgr5z98jnwm-quodlibet-full-4.7.1` (in the build log there is no `pythonMetadataCheckPhase` and no "No package metadata" line any more)
- `nix-build -A quodlibet --no-out-link` succeeds -> `/nix/store/nh9vaj5khd6mhj7pl341k0j7wmspshkd-quodlibet-4.7.1`, with `pythonMetadataCheckPhase` running
- `nixfmt --check` clean

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609177
base-commit: dd1459b3e9127e432541b58d51e812188ac33d63

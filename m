From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/angie-api: skip the stale_dns_cache gixy check
Date: Sat, 02 Jan 2027 01:29:39 +0000
Message-ID: <610391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610391
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nginx module's config writer runs `gixy` over the generated `nginx.conf` at build time. Since gixy moved to Gixy-Next 0.13 (#471466), its `stale_dns_cache` check fails this test's config: `upstream "backend-http"` uses the hostname `backend.example.com:8080`, which is resolved at start-up only. In this test the name comes from `extraHosts`, so there is nothing for that check to catch here.

The server node now sets `services.nginx.checkConfig.skips` to the four module defaults plus `stale_dns_cache`. The defaults are spelled out because a plain `checkConfig.skips = [ ... ]` definition at normal priority replaces the module's `mkOptionDefault` list (see #608178).

This is fallout from the gixy upgrade, like #608161, #606821, #607724 and #609384, and it currently makes `angie.passthru.tests.angie-api` fail to build on master.

###### Test results

`nix-build -A angie.passthru.tests.angie-api` passes on this branch: 23 `must succeed` steps, 0 failures, test script finished in 8.80 s, and the `.angie.version` assertion reads the expected version from the running server.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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

Assisted-by: Hermes Agent (deepseek-v4.1-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610391
base-commit: 8425fdd0768cc057edde01b52297ec1f5af600fd

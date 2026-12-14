From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zitadel: 2.71.7 -> 4.22.0
Date: Mon, 14 Dec 2026 23:16:02 +0000
Message-ID: <602551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602551
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214231602.9jqW91a-4GCLSIehLRcTVlHpg10JH8cATndZIo8k_sw@z>

Zitadel has a whole bag of vulnerabilities (#596648, #596646, #580843, #570425, #563479, #542115, #431585), some of which look really severe.

Zitadel has a new UI which is referred to as `Login V2` and runs as a whole separate service. The old interface is still packaged and I included a default setting to keep using it. This way we can focus on the service itself on this PR. zitadel-login can come later.

It also phones home telemetry now by default, I also disabled that as well.

A patch (https://github.com/zitadel/zitadel/pull/13040) is included to facilitate upgrading from 2.71.x. It is not merged upstream but makes it possible to have a full upgrade path from the currently packaged version.

Report of automated Testing by an LLM (x86_64-linux)
#### Build
  - `nix-build -A zitadel` succeeds, including the console and the generated protobuf code.
  - `versionCheckHook`: `zitadel --version` prints `4.22.0`.
  - `nixpkgs-review rev` on the package commit: 1 package built (`zitadel`), 0 failed. Nothing else depends on it. The module and release-notes commits change no packages.

  #### Smoke test, fresh install
  Throwaway PostgreSQL 17, `zitadel start-from-init --tlsMode disabled` with an admin user and a machine user with a PAT. Same test against 2.71.7 from `master` for comparison.

  | Check | 2.71.7 | 4.22.0 |
  |---|---|---|
  | health, OIDC discovery | ✅ | ✅ |
  | console page and main JS bundle | ✅ | ✅ |
  | Login V1 page and CSS | ✅ | ✅ |
  | OIDC `userinfo` with the PAT | ✅ | ✅ |
  | v2 `UserService/ListUsers` (Connect) with the PAT | Not Found | ✅ both users |
  | errors in the log | 0 | 0 |

  #### Upgrade from 2.71.7
  Database created with 2.71.7, then 4.22.0 started on it:
  - Without the patch, setup fails at step 64 with `type eventstore.command2[] does not exist` (zitadel/zitadel#13039).
  - With the patch (zitadel/zitadel#13040), setup completes with no errors. The existing PAT still works, the users are kept, the console loads, and the instance stays on Login V1.

  #### Module defaults
  - On a fresh 4.22.0 instance, an OIDC authorize request for the console client redirects to `/ui/v2/login/login` with upstream defaults, and to `/ui/login/login` with
  `DefaultInstance.Features.LoginV2.Required: false`.
  - Evaluated the module: both new settings default to `false`, and an explicit value overrides them. The generated `config.yaml` contains them, and 4.22.0 starts with exactly those values
  with no errors.
  - `ServicePing.Enabled: false` checked in the source only: zitadel then neither registers the report worker nor schedules the report job.
  - The NixOS manual builds with the release-notes entry.

  #### Not tested
  - Darwin and aarch64.
  - The module in a NixOS VM (it has no VM test).
  - A full browser login.
  - Upgrading a database that already ran step 64 (3.4.x and later 4.x).
  - Login V2 with the separate app.

I also did some manual testing by logging in and clicking around.

Made with the help of an LLM.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/602551
base-commit: 8d6fe94ee7f9af88c9621c777a6f12f5d90aec31

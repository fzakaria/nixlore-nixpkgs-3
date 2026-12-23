From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/wealthfolio: add OIDC options
Date: Wed, 23 Dec 2026 18:27:45 +0000
Message-ID: <606571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606571
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.wealthfolio.oidc.*` options for `WF_OIDC_*` (`wealthfolio-server` v3.13.1, `apps/server/src/oidc.rs` & `apps/server/src/config.rs`).

Assisted-by: Google Antigravity (Gemini) · NixOS module edit, evaluation checks, PR

| Option (`services.wealthfolio.oidc.*`) | Env / systemd | Default |
| --- | --- | --- |
| `enable` | enables OIDC env/assertions | `false` |
| `issuerUrl` | `WF_OIDC_ISSUER_URL` | `null` |
| `clientId` | `WF_OIDC_CLIENT_ID` | `null` |
| `clientSecretFile` | `LoadCredential` -> `WF_OIDC_CLIENT_SECRET` | `null` |
| `redirectUrl` | `WF_OIDC_REDIRECT_URL` | `null` |
| `scopes` | `WF_OIDC_SCOPES` (space-separated) | `[ "openid" "email" "profile" ]` |
| `allowedEmails` | `WF_OIDC_ALLOWED_EMAILS` (comma-separated) | `[ ]` |
| `allowedSubs` | `WF_OIDC_ALLOWED_SUBS` (comma-separated) | `[ ]` |
| `allowAny` | `WF_OIDC_ALLOW_ANY` | `false` |
| `postLogoutRedirectUrl` | `WF_OIDC_POST_LOGOUT_REDIRECT_URL` | `null` |
| `rpLogout` | `WF_OIDC_RP_LOGOUT` | `true` |
| `caFile` | `WF_OIDC_CA_FILE` | `null` |

Assertions:
- `authRequired -> (authPasswordHashFile != null || oidc.enable)` (enables OIDC-only deployments)
- `(authRequired || oidc.enable) -> corsAllowOrigins != "*"`
- `oidc.enable -> issuerUrl != null`, `clientId != null`, `redirectUrl != null`, `(allowedEmails != [] || allowedSubs != [] || allowAny)`

Verification (`x86_64-linux`):
- `nixfmt --check nixos/modules/services/web-apps/wealthfolio.nix`
- `nix eval` across 6 valid configs (password-only, OIDC-only, password+OIDC, `allowAny`, `authRequired = false`, `oidc.enable = false` with secret configured) and 7 invalid configs (missing auth, missing allowlist, wildcard CORS with password or OIDC, missing `issuerUrl`/`clientId`/`redirectUrl`)
- Inspected rendered `systemd.units."wealthfolio.service".text` and built `ExecStart` unit script (`bash -n` + mock `CREDENTIALS_DIRECTORY` execution verifying `WF_OIDC_CLIENT_SECRET` export)
- Built `nixosOptionsDoc` (`optionsCommonMark`) for `options.services.wealthfolio`
- No existing `nixosTests.wealthfolio` in tree.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606571
base-commit: aab97139d42162c4f883fdab1618bb3cb7e2b3c8

From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ntfy-sh: restart on failure, bind capability only when needed
Date: Tue, 27 Oct 2026 06:25:54 +0000
Message-ID: <579553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579553
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027062554.pEDrUmpKYZrjRcrX1QIw7s-DUibd4MSaxI1Vbc6kklc@z>

The `ntfy-sh` unit had no `Restart=`, so a crashed ntfy stayed down, along with the notifications it exists to deliver. The unit now restarts on failure (`Restart = "on-failure"`).

It also always kept `CAP_NET_BIND_SERVICE`, ambient and in the bounding set, while the module's default (and its nginx setup) listens on port 2586. The unit now grants the capability only when `listen-http`, `listen-https` or `smtp-server-listen` has a port below 1024. An address whose port doesn't parse keeps the capability, so no existing setup loses it.

I evaluated `serviceConfig` for: the default, `listen-http = ":80"`, `listen-https = "0.0.0.0:443"`, `smtp-server-listen = ":25"`, high ports only, `listen-http = ""` with `listen-unix`, and an unparsable `listen-http = "localhost"`. Only the privileged and unparsable cases keep the capability.

I wrote the change with Claude Code (Claude Opus 5.5), and the commit's `Assisted-by:` trailer discloses it. I reviewed it myself, per the automation/AI policy.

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
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.ntfy-sh` and `nixosTests.ntfy-sh-migration`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579553
base-commit: dede564fb07ea4ac9ca2bbd56d386d2c6cbac593

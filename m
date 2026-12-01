From: "abanksss" <abanksss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/freshrss: add Apache and OIDC support
Date: Tue, 01 Dec 2026 06:25:52 +0000
Message-ID: <595963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595963
X-GitHub-Login: abanksss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201062552.on6Hn_R-Iyg-iIxBs0jOoxQuqYCNnlsR7uBoyTFbrGM@z>

**Changes:**
- New FreshRSS Module Features: Adds Apache httpd webserver support which is required for the freshrss oidc implementation and adds options to configure the oidc settings through the nix module. Oidc is enabled through the preexisting authType option.
- FreshRSS Module Changes: Added default baseUrl derived from virtualHost
- New Packages: Packaged mod_auth_openidc 2.4.20.5, which provides Apache's oidc authentication functionality.

**Maintainership:** The new mod_auth_openidc package still needs a maintainer. I'd prefer to find an existing nixpkgs maintainer willing to take responsibility for it, but I'm willing to maintain it myself if nobody volunteers.

**Backport:** I'd also like to request a backport to release 26.11 once this is merged into master. The new package and FreshRSS module options should be backward-compatible, and having OIDC available on stable would be useful.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [NixOS tests] in [nixos/tests].
  - [x] Tested FreshRSS OIDC authentication through Authelia in a deployed NixOS MicroVM.
- [NixOS Release Notes]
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
GitHub: https://github.com/NixOS/nixpkgs/pull/595963
base-commit: bff8cb3e3e338a94e2417c701cc01e8178a49a20

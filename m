From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] terraform-providers.pocket-id_pocketid: init at 3.1.0; trozz_pocketid: remove
Date: Mon, 21 Dec 2026 18:43:53 +0000
Message-ID: <605649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605649
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221184353.SvV67xPZMUmGWnd1S5Uxu030hVPk6XBZFeVJkECvpXI@z>

The Pocket ID Terraform provider moved from [Trozz/terraform-provider-pocketid](https://github.com/Trozz/terraform-provider-pocketid) to [pocket-id/terraform-provider-pocketid](https://github.com/pocket-id/terraform-provider-pocketid), and its registry address changed from `Trozz/pocketid` to `pocket-id/pocketid`. New releases only come out under the new address. 

This PR follows the same pattern as #472126 (argocd) and #465529 (SAP).

```diff
+  pocket-id_pocketid   3.1.0   # new registry address
-  trozz_pocketid       2.5.0
+  trozz_pocketid       throw "... Try pocket-id_pocketid instead."
```

3.x only supports Pocket ID v3, which matches the `pocket-id` package in nixpkgs (3.2.0). It also removes several `pocketid_application_config` attributes and needs scoped API keys ([upstream PR](https://github.com/pocket-id/terraform-provider-pocketid/pull/140), [3.0.0 release](https://github.com/pocket-id/terraform-provider-pocketid/releases/tag/v3.0.0)), so I added a release note under Backward Incompatibilities.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605649
base-commit: 37e7cad0cced959b87db681a2a923d7261e5f57d

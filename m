From: "Faptimus420" <Faptimus420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: list-generations no longer shows system.nixos.label since switch to nixos-version --json
Date: Fri, 18 Dec 2026 21:13:38 +0000
Message-ID: <604410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604410
X-GitHub-Login: Faptimus420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218211338.ynoXKV3WniUR8t9v4ZXT_1Ps95yPKHf39cZU6zcxMnk@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Since #567238, `nixos-rebuild list-generations` gets generation info from `nixos-version --json` instead of reading the generation directory. As a side
effect, the "NixOS version" column now shows `system.nixos.version` instead of the generation's label.

Before, this column showed the contents of `<generation>/nixos-version`, which holds `system.nixos.label`. That is the same string the bootloader menu uses. Users who set `system.nixos.label` (or `system.nixos.tags`) to identify generations can no longer see those labels in `list-generations`. The `--json` output is also missing the label, so scripts that depend on it break too.

The label is still written to the generation (`<generation>/nixos-version`) and still shows in the boot menu. It is only missing from `list-generations`. PR #567238 does not mention the label, so this looks unintended.

### Steps to reproduce

1. Set a custom label in the configuration:
   ```nix
   system.nixos.label = "my-custom-label";
   ```
2. `sudo nixos-rebuild switch`
3. `nixos-rebuild list-generations`
4. Compare with `cat /run/current-system/nixos-version`

### Minimal reproducer
```nix

```
### Expected behaviour

The "NixOS version" column (and the matching `--json` field) shows `my-custom-label`, as it did on 26.05, and matches the bootloader entry.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

### Possible fix

Any of these would work:
- Add a `label` field to `nixos-version --json` and use it for this column (or a new "Label" column).
- Read `<generation>/nixos-version` again for this column only, and fall back to `nixosVersion` from the JSON.

### Additional context

- Regressed in: #567238 (merged 2026-09-28, first in 26.11)
- Bash `nixos-rebuild` has been removed in 26.11, so it can't be used as a workaround.
- Current workaround: read `/nix/var/nix/profiles/system-*-link/nixos-version` directly.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 26.11 (Zokor), 26.11.20261208.4d32be5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/qqkr0nk9ljjsybbw0nw3kiigrhpdqpkc-source`

### Notify maintainers

@thiagokokada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604410

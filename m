From: "LAK132" <LAK132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gelly: broken .desktop icon
Date: Tue, 22 Dec 2026 19:31:14 +0000
Message-ID: <606086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606086
X-GitHub-Login: LAK132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

the `.desktop` file for gelly doesn't have its `Icon=` value patched, so it ends up with a default icon (on KDE Plasma at the very least)

### Steps to reproduce

`nix-shell -p gelly`

### Minimal reproducer
```nix
`nix-shell -p gelly`
```
### Expected behaviour

icon should be the `io.m51.Gelly.svg` icon

### Screenshots

https://github.com/user-attachments/assets/193f3200-23f1-4202-af71-ed6cf9c65a69

### Relevant log output
```console

```
### Additional context

seems to be fixed with
```nix
(gelly.overrideAttrs (old: {
	postInstall = (old.postInstall or "") + ''
		substituteInPlace $out/share/applications/io.m51.Gelly.desktop \
			--replace-fail "Icon=io.m51.Gelly" "Icon=$out/share/icons/hicolor/scalable/apps/io.m51.Gelly.svg"
	'';
}))
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 26.11 (Zokor), 26.11.20261220.1fbe61b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-25.11"`
 - channels(lak132): `""`
 - nixpkgs: `/nix/store/f6m1z1j3pnf9kn1v4xdj7mp9q60zq99p-source`

### Notify maintainers

@minijackson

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606086

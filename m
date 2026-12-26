From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvfs: DSLR cameras are not mounted due to missing udev permissions
Date: Sat, 26 Dec 2026 07:58:49 +0000
Message-ID: <607548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607548
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When I connect my DSLR camera to my NixOS system, it is not automatically mounted. This is because while `gvfs` uses `libgphoto2`, it does not add it as a udev package.

After setting `services.udev.packages = [ pkgs.libgphoto2 ];` in my configuration, it works normally, which is likely the fix that should be applied in nixpkgs.

### Steps to reproduce

1. Use a system that runs gvfs (eg Gnome).
2. Connect a DSLR camera over USB.
3. The camera is not mounted automatically.

### Minimal reproducer

```nix

```

### Expected behaviour

The camera is automatically mounted.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.11 (Zokor), 26.11.20261214.58ac2f0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05, nixos-25.11-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/pq1cfy9q5cwsa1k02jmvab13cqsv8pr1-source`

### Notify maintainers

@bobby285271 @jtojnar @nekowinston @theCapypara @thunze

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607548

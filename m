From: "daimond113" <daimond113@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/k3s: rendered types differ due to YAML 1.2 format
Date: Mon, 21 Dec 2026 14:49:11 +0000
Message-ID: <605571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605571
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

In [2472086](https://github.com/NixOS/nixpkgs/commit/24720865f562c4b839e246c1e78df97e157afe96) (#549974), the format was set to YAML 1.2, which is incorrect, as Kubernetes and K3s use YAML 1.1. This in turn means that entries such as `"off"` get rendered as `off`, which then gets parsed as a bool.

### Steps to reproduce

Set any field that gets rendered by the manifest formatter, e.g. a manifest with `hello = "off"`, and see that the rendered file contains `hello: off`.

### Expected behaviour

The rendered manifest should use YAML 1.1, quoting strings such as "off".

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05pre1144026.1e69be93f906`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `not found`

### Notify maintainers

@NixOS/k3s

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605571

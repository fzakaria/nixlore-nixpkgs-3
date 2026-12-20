From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: EFI variables lose their flags on read
Date: Sun, 20 Dec 2026 11:29:28 +0000
Message-ID: <605034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605034
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220112928.H0X-NXRBEQax4odj2WuhNOy8kx4fAil4lXICeS--JwI@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Reading EFI variables in `nixos-test-driver` clears its `flags` field.

### Steps to reproduce

Checkout 37263c378cb7914a9176fc48ca621c60f53b2ffc

### Minimal reproducer

This can be seen via the efivars test, which creates a `Demo` var with flags: https://github.com/NixOS/nixpkgs/blob/19eb869fa6c0ea9304bbae8a9856ea0f7f928ed5/nixos/tests/nixos-test-driver/efivars.nix#L82 and then prints that var.

```shell
$ out=$(nix-build --no-out-link -A nixosTests.nixos-test-driver.efivars)
$ nix log "$out" | tail -n 20
[...]
Authenticated Variable
======================
Name:                'Demo'
Vendor UUID:         f8729fa1-54b5-d74b-a0c2-2762bd854691
Monotonic Count:     0
Public Key Index:    0
State:               VAR_HEADER_VALID_ONLY | VAR_ADDED
Flags:
Data Length:         1 bytes
0)  2b                                                |+|
[...]
```

### Expected behaviour

I'd expect `Flags: NON_VOLATILE BOOTSERVICE_ACCESS RUNTIME_ACCESS` here.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

https://github.com/NixOS/nixpkgs/blob/19eb869fa6c0ea9304bbae8a9856ea0f7f928ed5/nixos/lib/test-driver/src/test_driver/efi.py#L102 looks suspicious.

Not sure if that's intentional?

### System metadata

```
 - system: `"x86_64-linux"`
[...]
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `""`
[...]
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/605034

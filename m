From: "TroyKomodo" <TroyKomodo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: chiaki-ng
Date: Mon, 14 Dec 2026 11:02:40 +0000
Message-ID: <602281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602281
X-GitHub-Login: TroyKomodo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

```
nix build github:NixOS/nixpkgs/a349d4b3ce421fa2a68b233bf13609665ebf0884#chiaki-ng
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357565587

### Relevant log output

```console
File "/nix/store/96n65qb3b2xx8kws2xx8s6n27vsv96bn-nanopb-generator-0.4.9.1/bin/nanopb_generator.py", line 2
    PATH=${PATH:+':'$PATH':'}
         ^
SyntaxError: invalid syntax
```

### Additional context

Related issues
 
- #599542 keeps `nanopb_generator.py` a Python script.
- #601544 adds nanopb tests which, per its description, fail with #599542.
- #599050 backports #598646 to release-26.11, which would carry this
  breakage there.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6, NixOS, 27.05 (Axolotl), 27.05.e713fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.24.3) 2.35.6`
 - nixpkgs: `/nix/store/br706si4f8pzjms39n16gnwfbr6qmika-source`

### Notify maintainers

@devusb 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602281

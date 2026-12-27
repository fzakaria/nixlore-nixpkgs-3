From: "MisterKartoffel" <MisterKartoffel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vellum
Date: Sun, 27 Dec 2026 18:08:08 +0000
Message-ID: <608153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608153
X-GitHub-Login: MisterKartoffel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227180808.bF3KHQLWI1swB6G6NO9tAADadRl0ZNNegaBPNUySyi4@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs/nixos-unstable#vellum`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358379245

### Relevant log output

```console
Finished `release` profile [optimized] target(s) in 5m 47s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 5 minutes 48 seconds
Running phase: checkPhase
Executing cargoCheckHook
cargoCheckHook flags: -j 2 --profile release --target x86_64-unknown-linux-gnu --offline --
   Compiling vellum v1.0.0 (/build/source)
    Finished `release` profile [optimized] target(s) in 2.46s
     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/build/vellum/138b987ba5ea780d/out/vellum-138b987ba5ea780d)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
Running phase: installPhase
Executing cargoInstallHook
install: cannot stat '/completions/vellum.bash': No such file or directory
```

### Additional context

My local system below does not reflect the nixpkgs rev that has this build failure, because I hit it in CI: https://github.com/Nivology/flake/actions/runs/52056908356.
I did, however, run the steps to reproduce it in my local system and reproduced this issue successfully.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/ylp7amg8n56i7r2f183sl0c558wgyir1-source`

### Notify maintainers

@greyxp1 @imnotpoz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608153

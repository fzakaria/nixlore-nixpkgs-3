From: "jd-raymaker" <jd-raymaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waytrogen
Date: Sat, 26 Dec 2026 23:54:46 +0000
Message-ID: <607816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607816
X-GitHub-Login: jd-raymaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226235446.RaetR8nSmgKPLX7xAFybGDd5oRNGcx_-K8DS0e7LATU@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Cargo successfully compiles but Meson's completion-generation targets fail.

### Steps to reproduce

Install waytrogen in shell:
`nix-shell -p waytrogen`

or permanently in config:
```
{
  environment.systemPackages = with pkgs; [ waytrogen ];
}
```

### Minimal reproducer

```nix

```

### Expected behaviour

waytrogen compiles

### Screenshots

_No response_

### Relevant log output

```console
[2/4] Generating src/bash-completion with a custom command
FAILED: [code=1] src/waytrogen.bash 
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/cp target/completions/waytrogen.bash src/waytrogen.bash
cp: cannot stat 'target/completions/waytrogen.bash': No such file or directory
[3/4] Generating src/zsh-completion with a custom command
FAILED: [code=1] src/_waytrogen 
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/cp target/completions/_waytrogen src/_waytrogen
cp: cannot stat 'target/completions/_waytrogen': No such file or directory
[4/4] Generating src/fish-completion with a custom command
FAILED: [code=1] src/waytrogen.fish 
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/cp target/completions/waytrogen.fish src/waytrogen.fish
cp: cannot stat 'target/completions/waytrogen.fish': No such file or directory
ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/w7inp3rcbr7sv462yrcqx403w6szp9l3-waytrogen-1.0.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qadih4yxx948v0j2xd881hids9q8gm3n-waytrogen-1.0.1
       Last 25 log lines:
       >    | ^^^^^^^^^^^^^^^^^^^^^^
       >    |
       > help: consider removing the dependency on `regex_static`
       > warning: unused dependency `tokio`
       >   --> Cargo.toml:34:1
       >    |
       > 34 | tokio = { version = "1.52.3", features = ["rt"] }
       >    | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >    |
       > help: consider removing the dependency on `tokio`
       > warning: `waytrogen` (manifest) generated 3 warnings
       >     Finished `release` profile [optimized] target(s) in 1m 54s
       > [2/4] Generating src/bash-completion with a custom command
       > FAILED: [code=1] src/waytrogen.bash
       > /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/cp target/completions/waytrogen.bash src/waytrogen.bash
       > cp: cannot stat 'target/completions/waytrogen.bash': No such file or directory
       > [3/4] Generating src/zsh-completion with a custom command
       > FAILED: [code=1] src/_waytrogen
       > /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/cp target/completions/_waytrogen src/_waytrogen
       > cp: cannot stat 'target/completions/_waytrogen': No such file or directory
       > [4/4] Generating src/fish-completion with a custom command
       > FAILED: [code=1] src/waytrogen.fish
       > /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/cp target/completions/waytrogen.fish src/waytrogen.fish
       > cp: cannot stat 'target/completions/waytrogen.fish': No such file or directory
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/w7inp3rcbr7sv462yrcqx403w6szp9l3-waytrogen-1.0.1.drv
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6+1`
- nixpkgs: `/nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607816

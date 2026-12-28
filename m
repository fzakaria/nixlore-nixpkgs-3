From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hackernews-tui: wrong meta.mainProgram value
Date: Mon, 28 Dec 2026 11:16:55 +0000
Message-ID: <608421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608421
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

`meta.mainProgram = "hackernews-tui";` but the build generates only `$out/bin/hackernews_tui`

### Steps to reproduce

```sh
nix --experimental-features "flakes nix-command" eval github:nixos/nixpkgs/2d8746bc1eb85fc951a1bf9abb1a9d0f7a9791df#hackernews-tui.meta.mainProgram
```

Outputs `"hackernews-tui"`

### Minimal reproducer

```nix
nix --experimental-features "flakes nix-command" eval github:nixos/nixpkgs/2d8746bc1eb85fc951a1bf9abb1a9d0f7a9791df#hackernews-tui.meta.mainProgram
```

### Expected behaviour

`meta.mainProgram = "hackernews_tui";`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.114.1-microsoft-standard-WSL2, Ubuntu, 26.04.1 LTS (Resolute Raccoon), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/kihcyaaxabgdv5mgh46pwwfrgqin95dr-nixpkgs/nixpkgs`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608421

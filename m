From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qq: auto-patchelf could not satisfy dependency
Date: Sat, 26 Dec 2026 05:47:02 +0000
Message-ID: <607528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607528
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226054702.dvF7YpAYJY0rGZOYf5iFSwbrvBjh-XwYPd56MWDIXrw@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

```
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libhogweed.so.6 wanted by /nix/store/khxjryhms5sfsx8lfqpyxh66dsasya86-qq-3.2.35-2026-11-03/opt/QQ/resources/app/avsdk/librtmp.so
error: auto-patchelf could not satisfy dependency libnettle.so.8 wanted by /nix/store/khxjryhms5sfsx8lfqpyxh66dsasya86-qq-3.2.35-2026-11-03/opt/QQ/resources/app/avsdk/librtmp.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
reading sources... [ 25%] howto/instrumentation
error: Cannot build '/nix/store/4ig5ypznpijqzrnlld1w6myhqyzf3wjc-qq-3.2.35-2026-11-03.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/khxjryhms5sfsx8lfqpyxh66dsasya86-qq-3.2.35-2026-11-03
```

### Steps to reproduce

```nix
  environment.systemPackages =
    with pkgs;
    [
qq
]
```

### Minimal reproducer

```nix

```

### Expected behaviour

can be installed

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4, NixOS, 26.11 (Zokor), 26.11pre1037713.241313f4e8e5`
 - multi-user?: `yes`
 -  sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(wzy): `"json-c-0.16, librime-1.8.5"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/shi3hd2lfr3ami7d32grdfcki6k2d595-nixos/nixos`

### Notify maintainers

@Bot-wxt1221
@ryan4yin 
@Prince213 
@fee1-dead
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
GitHub: https://github.com/NixOS/nixpkgs/issues/607528

From: "mx4492" <mx4492@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] txt2man: mention runtime dependencies on gawk and coreutils
Date: Thu, 08 Sep 2016 10:33:40 +0000
Message-ID: <18429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18429
X-GitHub-Login: mx4492
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The commit message in 1a2b47463b45c2b05ec80ade28781afc986576af is
incorrect -- the package seemed to work because only the help message
was invoked:

```
result/bin/txt2man -h
```

To guard against such trivial successes, this commit introduces a
test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18429
base-commit: 7c8f19b31bdb98404ad3bc9b7d8007207c2387de

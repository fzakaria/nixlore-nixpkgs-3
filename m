From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bin bash cleanup
Date: Sat, 01 Oct 2016 11:22:55 +0000
Message-ID: <19125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19125
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Found #183 and did some cleanup on hard coded `/bin/bash` paths.  The remaining `/bin/bash` occurrences found via `grep '\b/bin/bash/\b'` are calls to `sed` or substitutions.

Some things I like to have reviewed:
1. Would it be even better to use `stdenv.shell` instead of `bash`?
2. I assume that the shell scripts from this changeset that use `#!/bin/bash` are patched automatically somewhere?  I still adapted them to use `@bash@` to be explicit.
3. Do I have to do some testing for each package changed or does the CI cover this?
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19125
base-commit: 2040d3f391d454dbf12e7e2ce93501ae73f19a9d

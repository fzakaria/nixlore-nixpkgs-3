From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/stage2: Fix behavior when invoked with some early mounts present
Date: Fri, 23 Dec 2016 03:15:56 +0000
Message-ID: <21370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21370
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a suggested fix for issue #21224, which is NixOS being fragile about having its stage-2 bootscript invoked with /proc but not /run having been mounted before that point, and failing obscurely in that configuration.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
I've verified that this boots for me and does the right thing with only the /proc mount being present.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21370
base-commit: 556ca974aa0750c7a120d952601ebaacd1a658c3

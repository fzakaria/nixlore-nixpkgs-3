From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Merge master into staging
Date: Fri, 22 Mar 2019 04:16:29 +0000
Message-ID: <58106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58106
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There's currently a conflict between master and staging, that's because both 393b359f13f1685c1a1d4bae4f89fa0ead726ce5 by @matthewbauer and 111e42e8a6437f47a96e64c0cbea0381ff65965f by @dtzWill modified the same patch located at `pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch`. I tested this merge by building `plasma-workspace`, and I manually verified both sides of the patch looks good. The only conflict was:
```
++<<<<<<< HEAD
 +@@ -33,62 +42,134 @@ fi
++=======
+ @@ -33,61 +42,142 @@ fi
++>>>>>>> origin/master
```
cc @vcunat

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58106
base-commit: 7957a93520d458727c19532c607f6d7176f78207

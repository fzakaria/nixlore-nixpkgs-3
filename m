From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] WIP: OpenJDK 9 ea
Date: Fri, 07 Jul 2017 00:29:40 +0000
Message-ID: <27194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27194
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Start figuring out how to build it before it's officially released.  :)

###### Things done

- OpenJDK Specific Tasks
  - [ ] Test `minimal` (`jre9_headless`)
  - [ ] Figure out whether infinality patches are still relevant
  - [ ] Figure out whether `*.pf` symlink fix is still necessary
  - [ ] Decide if a bootstrap JDK external to nixpkgs is required
  - [x] Test 32-bit
  - [ ] Keep up with ongoing ea builds (http://jdk.java.net/9/, now at 180)
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] ~~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~ (no tests for jdk ... would be nice to write some, but I think that's better done separately)
- [ ] ~~Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~~
  - obviously nothing depends on 9 yet, but we could try updating some 8 pkgs?
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

My current branch has all the gory details of my false starts, etc., and of course will need to some `rebase -i`ing before being merged.  It does build though -- `./result/bin/java -version` and `./result/bin/jshell` both work.  :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27194
base-commit: 8227568a7689a13d2a89995e6577980c0c42d4ea

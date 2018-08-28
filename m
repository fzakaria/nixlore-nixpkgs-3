From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 28 Aug 2018 20:26:01 +0000
Message-ID: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit is succinct and does the depredations. You can just read it, but they are:

1. Left in this PR.
   ```
   system ==> stdenv.buildPlatform.system
   ```
2. Left in this PR.
   ```
   stdenv.system ==> stdenv.buildPlatform.system
   ```
3. Proposed in other open PR.
   ```
   configureFlags = "--foo --bar"; ==> configureFlags = [ "--foo" "--bar" ];
   ```
4. Message improved in other PR
   ```
   isArm ==> isAarch32 # Already done during 18.03
   ```
5. Done in other PR
   ```
   buildPlatform ==> stdenv.buildPlatform
   ```
6. Done in other PR
   ```
   hostPlatform ==> stdenv.hostPlatform
   ```
7. Done in other PR
   ```
   targetPlatform ==> stdenv.targetPlatform
   ```

The rest make Nixpkgs itself comply. If this is accepted, sometime after 18.09 is forked I'll merge another PR to actually remove them.

###### Motivation for this change

See #27069. This makes there be only one non-deprecated way to inspect the build/host/target platform in most cases. `stdenv.is*` is kept, unlike as in in the issue, since it is the most popular and already a shorthand.

The `configureFlags` change is unrelated except I earlier did the work of making nixpkgs obey it. It would be nice to deprecate that too so the work doesn't just bit-rot away.

###### Things done

No hashes should be changed.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45717
base-commit: 24209d29f08c9f0dfeffffd2b30d0aebd536341e

From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jq: build from Git tag (instead of dist tarball)
Date: Sat, 19 Oct 2019 01:38:02 +0000
Message-ID: <71375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71375
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This involves vendoring the Bundler specification for the docs's Rake invocation for now, but next release will mean a switch to Python (patching ~the same files). (I've already done this on Python for docs building, and it's kind of easier. Less vendoring for sure.)

We also now check with Valgrind by default, as per upstream. This takes longer. (We can turn this off by default if necessary to restore old installCheck times.)

###### Motivation for this change

I wanted to try out an unstable version of jq, and needed to make most of these changes anyways.

As per NixOS/nixpkgs#31236, building from source (here, Git) should be encouraged over building from release or distribution tarballs. This makes it easier to patch the derivation to use alternative VCS branches, among other benefits.

Valgrind is on by default in the Makefile, but we haven't ran the tests with it because they automatically turned it off when dependency discovery failed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)

  |        | out      | bin             | lib             | man           | doc         | dev             |
  |--------|----------|-----------------|-----------------|---------------|-------------|-----------------|
  | before |  96      | 29_528_224      | 29_492_112      | 32_064        | 14_568      | 29_541_768      |
  | after  |  96 (+0) | 29_528_224 (±0) | 29_492_112 (±0) | 32_784 (+720) | 14_568 (±0) | 29_541_768 (±0) |

  (Building with `{ enableValgrindChecks = false; }` does not change the closure size.)

- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @7c6f434c @globin

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/71375)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71375
base-commit: 1ca55e5c3b08be8cedd226421df8424ce63e4a3a

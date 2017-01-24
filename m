From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swift: init at 3.1
Date: Tue, 24 Jan 2017 16:28:12 +0000
Message-ID: <22098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add dependency 'libblocksruntime'.

#11463

###### Motivation for this change


###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Review/testing/feedback requested!

Short-term TODO:

* [ ] Check what value is appropriate for 'license'
* [ ] Is it okay to put a copy of `build-presets.ini` in the tree?
* [x] Revisit packaging 3.0.2 (or a different release)
* [x] Fix use of paxctl on machines without grsecurity enabled

Things to pay attention to, and other thoughts:
Misc notes:

* Does not build nicely on Linux (non-NixOS) without sandbox, but I don't think that's a serious problem.
* `swiftc`, `swift-pm`, and the swift REPL seem to work in my limited testing.
* Tests are not executed, might be nice to fix and enable as many of these as possible.
* A number of problems occur due to swift projects wanting everything to be prefixed with "/usr", to the point that this is hard-coded in a number of places.  I patch around the ones that broke functionality I tested but there's probably more.
* Normally we use a cc-wrapper to fixup clang invocations but here I kludge them directly into the compiler O:).  This is done so the just-built clang can be used to build the rest of the code while still being able to find the paths to their build dependencies.  Even if this is okay, maybe the installed clang should be unmangled and wrapped with cc-wrapper?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22098
base-commit: c9ecc70880c00239b9ea5f1bbf3a9930886c9ad8

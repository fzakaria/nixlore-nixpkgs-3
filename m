From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] purePackages.octave: 0.7 -> 0.9
Date: Sun, 12 Mar 2017 01:37:05 +0000
Message-ID: <23777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23777
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates this package to the latest version, and also fixes a compile error (see #23253).

Although this package now builds, any Pure program that tries to use this package will segfault due to an upstream error in the Octave embedding API.  This error is not present in Octave 4.0, and is fixed in Octave 4.3 (unstable).  See https://groups.google.com/forum/#!topic/pure-lang/TRWnZkvHIqo for more info.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23777
base-commit: 3ea16e98b4722a86ccc38939100390b7abdfe72e

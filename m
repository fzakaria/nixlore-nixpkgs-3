From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Thu, 02 Apr 2020 04:53:21 +0000
Message-ID: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds two different kinds of flags to enable different optimizations in building the CPython interpreter.  One makes the resulting interpreter run about 16% faster, and the other makes it about 6% faster; the combined speedup is 25%.

---

One of the flags is `./configure --enable-optimizations`.  Upstream recommends this by having ./configure print a warning if omitted:

    If you want a release build with all stable optimizations active
    (PGO, etc), please run ./configure --enable-optimizations

We're doing a build to distribute to people for day-to-day use, doing things other than developing the Python interpreter.  So that's certainly a release build -- this means us.

And it turns out they aren't kidding!  Running upstream's own preferred benchmarking suite, [pyperformance](https://pyperformance.readthedocs.io/), before and after adding this flag finds a 16% speedup, as the median across the 60 benchmarks in the suite.

This one makes the Python build take somewhat longer, because PGO means first building an instrumented version, running that through some task to get a profile, then building again using the profile.

Fortunately in 2019 a good, short profile task was developed: it takes about 2min to run, and produces good results.  That appears upstream in 3.8, but it takes just a line to backport the same task (it's just a list of files in the test suite) to each older version, so we do that.  That keeps the effect on build time moderate, and well worthwhile for a 16% speedup to users' Python applications.

---

The two other flags are `-Wl,-O1 -Wl,-Bsymbolic-functions`, passed to the compiler at each linking step.  These cause the linker to get the flags `-O1 -Bsymbolic-functions`, and those turn on certain optimizations.  (Details in commit message.)

I learned about these flags from a close look at how Debian builds the Python interpreter.  Both have been used in every Debian and Ubuntu release since 2008; `-Wl,-O1` has been there even longer.  Adding them on top of `--enable-optimizations` gives an additional 6% median speedup.

---

Benchmark results for the combined changes: out of the 60 benchmarks in the suite, the median speedup is 25% (meaning 1.25x faster, taking 20% less time.)  The middle half range from 18% to 32% faster.  All get at least a little faster; two of them by less than 10%, and two of them by over 50%.

Those results are all for Python 3.7, as that's the default `python3`.  Python 3.9, 3.8, and 3.6 see similar, slightly smaller results, with median speedups of 22%, 22%, and 23% respectively.  All results are on my Linux desktop, with an Intel Core i7-8700K (Coffee Lake) CPU.

For numbers on each individual benchmark in the suite, see:
  https://gist.github.com/gnprice/e218f23d97e19a9dd1a15fe27bc61b5f

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
     - [x] python39
     - [x] python38
     - [x] python37
     - [x] python36
     - [x] python35
     - [x] python27
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84072
base-commit: a1e13f6140a568b73c1c36bb9ef79d7876ccaae3

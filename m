From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] stdenv: support __structuredAttrs, opt-in per package
Date: Sun, 12 Apr 2020 00:44:14 +0000
Message-ID: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR is inspired by #72074, and is
 * a short, simple, and (I hope) mergeable PR,
 * that enables individual packages to start opting into structured attrs,
 * and also smooths the path to merging the bulk of the changes in #72074.

The key design choice in this PR is that we craft our stdenv changes to make it work both with and without structured attrs enabled.  Happily, this only adds a modest amount of complexity relative to supporting only the structured-attrs case.

This PR replaces only a small fraction of the changes in #72074.  The majority of the work represented in that PR is about fixing individual packages (lots and lots of them!) to work correctly with structured attrs.  My hope is that merging this PR will in turn make it easier to merge many of those changes too.

I'd love to hear feedback from the people who've been authoring and reviewing #72074, including @globin @lheckemann @jtojnar @Ericson2314 @FRidh @teto @Ma27, as well as naturally anyone else interested.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I've tested this PR from two angles:

 * **Clean as is**: With this PR as is, not yet turning on structured attrs, I believe it has no effect on how any package is built.  (Modulo unknown bugs.)

 * **Works when enabled**: For most of the simpler packages in the tree, turning on structured attrs on top of this PR should Just Work.  That means no further edits are necessary, and again no effect on how the package gets built.

   (More-complex packages will need edits of their own in order to migrate; #72074 includes many examples.)

I've tested each of these on a random sample of packages.  To find subtle differences that don't simply cause the build to fail, I compared the build log against baseline.

For comparing build logs, a plain diff shows a lot of noise -- due to the different output path, and to nondeterminism in e.g. the order sources get compiled in.  I wrote a little script to normalize these out.  In many cases that made the diff between logs completely empty; in the rest, I read through the remaining diff by hand.

The results were (expand here):
* **Clean as is**: I sampled 10 packages using `grep -wl stdenv.mkDerivation | shuf` (skipping 1 unfree).  I also took the same sample of 25 simpler packages used for the other test, below.

   35/35 built successfully.  26/35 (5/10 of the broad sample, 21/25 of the simple-package sample) had identical build logs after normalization; and for the other 9/35 I read the complete diffs and determined there was no change.  So 35/35 had no change detectable in the build log.

   One of these packages was `palemoon`, a web browser, with naturally a fairly complex build.

   Also naturally I rebuilt the whole toolchain at the tip of the PR, and everything seems to work fine.  I didn't inspect the build logs for this part.

 * **Works when enabled**: I sampled 25 packages from the simpler packages in the tree (direct callers of stdenv.mkDerivation, <= 30 lines long.)
    * 25/25 build successfully with structured attrs.
    * For 22/25, the build log shows no detectable difference.  (Of these 16 had empty diff after normalization; the other 6 were short and easy to read.)
    * 3/25 were more interesting:
      * For one package (`gbsplay`), the build logs expose a bug in the package expression!  I'll send the fix as its own small PR (#85044).  After fixing the bug, enabling structured attrs has no effect, as hoped.
      * For one package (`artha`), the log shows an extra "Nothing to be done" line from `make`.  Harmless in itself, but I plan to investigate in case this is a subtle sign of some bug.
      * For one package (`closurecompiler`), when structured attrs is enabled the calculation of `SOURCE_DATE_EPOCH` gets thrown off by the `.attrs.sh` file.  I plan to debug this and fix.

      I should emphasize that the effects on these 3/25 only appeared when structured attrs was actually enabled.  At the tip of the PR, with `__structuredAttrs` remaining false, I built these packages as part of the "clean as is" testing above, and confirmed the build logs remained unchanged (after normalization.)

In short:

 * As is, these changes left the build unaffected for 100% of packages I tried, including some complex ones.

 * On taking the further step of actually enabling structured attrs, the build remained unaffected for about 90% of a sample of relatively-simple packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85042
base-commit: 11e0f5993b1caa28b9e1b8c3508c63e611214b43

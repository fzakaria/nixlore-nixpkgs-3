From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kent: init at 394
Date: Mon, 02 Mar 2020 19:39:50 +0000
Message-ID: <81550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81550
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Kent utilities are a very versatile and fast suite of bioinformatic tools that has been available for a long time. It has some very nice tools to optimize for visualization of big data.

###### Things done

I have put the `mit` license, however some of these tools are not allowed to be used outside non-profit organizations. My understanding of nixpkgs is that it is completely non-profit.

For `lib`, `inc` and `utils` the MIT wording has been used:

* <https://github.com/ucscGenomeBrowser/kent/blob/master/src/lib/LICENSE>
* <https://github.com/ucscGenomeBrowser/kent/blob/master/src/inc/LICENSE>
* <https://github.com/ucscGenomeBrowser/kent/blob/master/src/utils/LICENSE>

The licenses where there are exceptions from the `mit` license says this:
```
License hereby is granted for personal, academic and non-profit purposes
```
* <https://github.com/ucscGenomeBrowser/kent/blob/master/src/lib/README#L9>
* <https://github.com/ucscGenomeBrowser/kent/blob/master/src/jkOwnLib/README>

Should I choose something else than `mit`?

It is possible to build the ``utility suite`` without these libraries, but I am also working on adding `ensembl-vep`, where these libraries are required. Since there also are commercial binaries in nixpkgs, I don't think this should be a problem, but I am not a lawyer ..

I really hope these tools can be added to `nixpkgs`.

- [ x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x ] Ensured that relevant documentation is up to date
- [x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81550
base-commit: ebb5b9ab2e38afb58abd4723a407b39198675754

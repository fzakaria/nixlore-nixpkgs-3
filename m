From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xpdf: 4.00 -> 4.02
Date: Thu, 12 Sep 2019 20:55:11 +0000
Message-ID: <68616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68616
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* [Security Fixes](https://www.xpdfreader.com/security-fixes.html):

>     CVE-2018-7173: fixed in 4.01 [JBIG2Stream.cc]
>     CVE-2018-7174: fixed in 4.01 [XRef.cc]
>     CVE-2018-7175: fixed in 4.01 [JPXStream.cc]
>     CVE-2018-7452: fixed in 4.01 [JPXStream.cc]
>     CVE-2018-7454: fixed in 4.01 [XFAForm.cc]
>     CVE-2018-16368: fixed in 4.01 [Splash.cc]
>     CVE-2018-18651: fixed in 4.01 [Catalog.cc]
>     ...
* knownVulnerabilities (will be fixed in 5.00)
>     CVE-2018-7453: loop in PDF objects
>     CVE-2018-16369: loop in PDF objects
>     CVE-2019-9587: loop in PDF objects; will be fixed in 5.00
>     CVE-2019-9588: loop in PDF objects; will be fixed in 5.00
>     CVE-2019-16088: loop in PDF objects; will be fixed in 5.00
* Xpdf no longer uses t1lib (since 3.04)
* Printing support is enabled by default
* Add .desktop file

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```bash
$ nix path-info -Sh /nix/store/r3ws1zl6iwg267n74sh5saxm1xcqqnsy-xpdf-4.00
/nix/store/r3ws1zl6iwg267n74sh5saxm1xcqqnsy-xpdf-4.00	 539.3M
$ nix path-info -Sh /nix/store/9bclywymaxygr2cwsqaqjna5f618qzd2-xpdf-4.02
/nix/store/9bclywymaxygr2cwsqaqjna5f618qzd2-xpdf-4.02	 277.6M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68616
base-commit: 69493cc67a7be9b7913ec5a69339995956fabc63

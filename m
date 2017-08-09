From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] pythonPackages cleanup
Date: Wed, 09 Aug 2017 05:46:06 +0000
Message-ID: <28059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28059
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since vulnix depends on ZODB 5 I wanted to look into what would be required to bump that package in pythonPackages.

During this I discovered that a ton of packages related to Zope are not building on Python 3.6 and are several years out of date.

Here is what's been done in this PR and my rationale behind it:

- ### Removed subunit dependency for zope_testrunner
Since latest release it no longer depends on this module


- ### Removed aiohttp-cors dependency on zodb3
Never depended on zodb3, I'm guessing copy-paste error


- ### Dropped zope_browserresource
Lagging behind upstream by 4 years and not depended upon by any package


- ### Dropped zope_container
Lagging behind upstream by 3 years and not depended upon by any package


- ### Dropped almir
Looks abandoned to me, not updated since 2014


- ### Dropped zope_sqlalchemy
Previously only depended upon by almir and lagging behind upstream by 1 year


- ### Dropped zope_traversing
Lagging behind upstream by 3 years and not depended on by any packages


- ### Dropped zope_publisher
Lagging behind upstream by 6 years and not depended on by any packages
Has new major release


- ### Dropped zope_browser
Not updated since 2014, looks abandoned


- ### Dropped zope_security
3 years behind upstream


- ### Dropped zodb3
No longer depended upon by any packages


- ### Dropped zope_tales
No longer depended upon by any packages, no upstream updates since 2015, no nixpkgs updates since 2013


- ### Dropped pyramid_zodbconn
3 years behind upstream, not depended upon by anything


- ### Dropped zodburi
3 years behind upstream, not depended upon by anything


- ### Dropped ZEO
4 years behind upstream, not depended upon by anything
Upstream has since released a new major version


- ### Dropped pyramid_mailer
3 years behind upstream, not depended upon by anything


- ### Dropped repoze_sendmail
4 years behind upstream, not depended upon by anything


- ### Dropped hypatia
Not updated since 2014, looks abandoned


- ### Dropped pyramid_tm
4 years and 2 major releases behind upstream, not depended upon by anything

- ### Updated pecan
Not building

- ### Updated transaction
One major release behind and depended upon by ZODB

- ### Updated ZODB to latest major version

###### Things done

Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @domenkozar @cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28059
base-commit: f4ca99166a8b270b62ed81949ebc0612478fa716

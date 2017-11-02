From: "eschnett" <eschnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install python3.6-pelican-3.7.1 -- hash mismatch
Date: Thu, 02 Nov 2017 13:43:36 +0000
Message-ID: <31130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31130
X-GitHub-Login: eschnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to install `python3.6-pelican-3.7.1`. This fails with this error message:
```
[...]
  /nix/store/znkihm34vb0fbp1n8h70jagkg4x40zpb-pandoc-types-1.17.0.5
  /nix/store/zqfrjqmgjmr72j83gj7jwp90cfhx0qmc-python3.6-pytz-2017.2
  /nix/store/zsm6kwg6dh159qja0bfdgc070dp17q8b-http-client-tls-0.3.5.1-doc
  /nix/store/zzhx80rivpfzb8msk6dgww893p11fl0h-tasty-quickcheck-0.8.4-doc
fetching path ‘/nix/store/q2s90glf18r5c18szjpah6yyc9gm72cm-pelican-3.7.1-src’...

*** Downloading ‘https://cache.nixos.org/nar/1pjwqhdzw62pdb2qsav81rwqd121qn4pbhcsy3kxnm9gi48zl2ki.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/q2s90glf18r5c18szjpah6yyc9gm72cm-pelican-3.7.1-src’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  358k  100  358k    0     0   358k      0  0:00:01 --:--:--  0:00:01 1114k

hash mismatch in downloaded path ‘/nix/store/q2s90glf18r5c18szjpah6yyc9gm72cm-pelican-3.7.1-src’: expected 4f98b6975805708d68af319fbf184469f2716671e74d86d751798979ceca7d5a, got b4ddbe135b25270492a633de55ea17c493b7fd80f255a2530e166454ff739443
fetching path ‘/nix/store/dh8l6311gzr3rr9x8rscqdv86i1nky59-IOKit-osx-10.11.6’...
killing process 2381
cannot build derivation ‘/nix/store/gk7cs4wx52p7jb05sndsnknaiiam6yhn-python3.6-pelican-3.7.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/gk7cs4wx52p7jb05sndsnknaiiam6yhn-python3.6-pelican-3.7.1.drv’ failed
```
### Steps to reproduce
```
nix-env -j1 -i python3.6-pelican-3.7.1
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
Darwin Redshift 16.7.0 Darwin Kernel Version 16.7.0: Wed Oct  4 00:17:00 PDT 2017; root:xnu-3789.71.6~1/RELEASE_X86_64 x86_64 i386 MacBookPro11,5 Darwin

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.14

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"18.03pre114679.8502d94b31"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31130

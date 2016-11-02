From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 7
Date: Wed, 02 Nov 2016 09:59:13 +0000
Message-ID: <20078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20078
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last hunt](https://github.com/NixOS/nixpkgs/issues/19884).


## Notes on the list
1. The reports have been roughly grouped by the package name. This
   isn't perfect, but is intended to help identify if a whole group
   of reports is resolved already.
2. Some issues will be duplicated, because it affects multiple packages.
   For example, there are sometimes problems that impact thunderbird,
   and firefox. LWN might report in one vulnerability "thunderbird
   firefox". These names have been split to make sure both packages get
   addressed.
3. By each issue is a link to code search for the package name, and
   a Github search by filename. These are to help, but may not return
   results when we do in fact package the software. If a search
   doesn't turn up, please try altering the search criteria or
   looking in nixpkgs manually before asserting we don't have it.

# Instructions:

1. Triage a report: If we don't have the software or our version isn't
   vulnerable, tick the box or add a comment with the report number,
   stating it isn't vulnerable.
2. Fix the issue: If we do have the software and it is vulnerable,
   either leave a comment on this issue saying so, even open a pull
   request with the fix. If you open a PR, make sure to tag this
   issue so we can coordinate.
3. When an entire section is completed, move the section to the
   "Triaged and Resolved Issues" `details` block below.

## Upon Completion ...

 - [x] Update https://github.com/NixOS/nixpkgs/issues/13515 with a
    summary.

Without further ado...



### Assorted (21 issues)
 - [x] [`#705119`](https://lwn.net/Vulnerabilities/705119/) ([search](http://search.nix.gsc.io/?q=cairo&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=cairo+in%3Apath&type=Code))  cairo: denial of service
 - [x] [`#704699`](https://lwn.net/Vulnerabilities/704699/) ([search](http://search.nix.gsc.io/?q=nss&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nss+in%3Apath&type=Code))  nspr, nss: information disclosure
 - [x] [`#705125`](https://lwn.net/Vulnerabilities/705125/) ([search](http://search.nix.gsc.io/?q=ImageMagick&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ImageMagick+in%3Apath&type=Code))  imagemagick: multiple vulnerabilities
 - [ ] [`#705216`](https://lwn.net/Vulnerabilities/705216/) ([search](http://search.nix.gsc.io/?q=tar&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tar+in%3Apath&type=Code))  tar: file overwrite
 - [x] [`#705214`](https://lwn.net/Vulnerabilities/705214/) ([search](http://search.nix.gsc.io/?q=memcached&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=memcached+in%3Apath&type=Code))  memcached: code execution
 - [x] [`#704699`](https://lwn.net/Vulnerabilities/704699/) ([search](http://search.nix.gsc.io/?q=nspr&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nspr+in%3Apath&type=Code))  nspr, nss: information disclosure
 - [x] [`#704698`](https://lwn.net/Vulnerabilities/704698/) ([search](http://search.nix.gsc.io/?q=nginx&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nginx+in%3Apath&type=Code))  nginx: privilege escalation
 - [x] [`#704922`](https://lwn.net/Vulnerabilities/704922/) ([search](http://search.nix.gsc.io/?q=nodejs-tough-cookie&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nodejs-tough-cookie+in%3Apath&type=Code))  nodejs-tough-cookie: denial of service
 - [x] [`#705213`](https://lwn.net/Vulnerabilities/705213/) ([search](http://search.nix.gsc.io/?q=libxml2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libxml2+in%3Apath&type=Code))  libxml2: code execution
 - [ ] [`#703767`](https://lwn.net/Vulnerabilities/703767/) ([search](http://search.nix.gsc.io/?q=chromium-browser&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chromium-browser+in%3Apath&type=Code))  chromium-browser: multiple vulnerabilities
 - [x] [`#704924`](https://lwn.net/Vulnerabilities/704924/) ([search](http://search.nix.gsc.io/?q=tre&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tre+in%3Apath&type=Code))  tre: code execution
 - [x] [`#704712`](https://lwn.net/Vulnerabilities/704712/) ([search](http://search.nix.gsc.io/?q=seamonkey&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=seamonkey+in%3Apath&type=Code))  mozilla: two vulnerabilities
 - [x] [`#704702`](https://lwn.net/Vulnerabilities/704702/) ([search](http://search.nix.gsc.io/?q=perl-Image-Info&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=perl-Image-Info+in%3Apath&type=Code))  perl-Image-Info: information disclosure
 - [x] [`#705124`](https://lwn.net/Vulnerabilities/705124/) ([search](http://search.nix.gsc.io/?q=chromium&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chromium+in%3Apath&type=Code))  chromium: denial of service
 - [x] [`#704834`](https://lwn.net/Vulnerabilities/704834/) ([search](http://search.nix.gsc.io/?q=openstack-manila-ui&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openstack-manila-ui+in%3Apath&type=Code))  openstack-manila-ui: cross-site scripting
 - [x] [`#705120`](https://lwn.net/Vulnerabilities/705120/) ([search](http://search.nix.gsc.io/?q=qemu-kvm&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu-kvm+in%3Apath&type=Code))  qemu-kvm: multiple vulnerabilities
 - [x] [`#668545`](https://lwn.net/Vulnerabilities/668545/) ([search](http://search.nix.gsc.io/?q=libpng&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libpng+in%3Apath&type=Code))  libpng: read underflow
 - [x] [`#620056`](https://lwn.net/Vulnerabilities/620056/) ([search](http://search.nix.gsc.io/?q=sssd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=sssd+in%3Apath&type=Code))  sssd: restriction bypass
 - [x] [`#704701`](https://lwn.net/Vulnerabilities/704701/) ([search](http://search.nix.gsc.io/?q=qemu&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu+in%3Apath&type=Code))  qemu: three vulnerabilities
 - [x] [`#704697`](https://lwn.net/Vulnerabilities/704697/) ([search](http://search.nix.gsc.io/?q=asterisk&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=asterisk+in%3Apath&type=Code))  asterisk: two vulnerabilities
 - [x] [`#704712`](https://lwn.net/Vulnerabilities/704712/) ([search](http://search.nix.gsc.io/?q=firefox&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=firefox+in%3Apath&type=Code))  mozilla: two vulnerabilities

### graphicsmagick (3 issues)
 - [x] [`#704703`](https://lwn.net/Vulnerabilities/704703/) ([search](http://search.nix.gsc.io/?q=graphicsmagick&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=graphicsmagick+in%3Apath&type=Code))  graphicsmagick: three vulnerabilities
 - [x] [`#704711`](https://lwn.net/Vulnerabilities/704711/) ([search](http://search.nix.gsc.io/?q=graphicsmagick&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=graphicsmagick+in%3Apath&type=Code))  graphicsmagick: multiple vulnerabilities
 - [x] [`#704704`](https://lwn.net/Vulnerabilities/704704/) ([search](http://search.nix.gsc.io/?q=graphicsmagick&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=graphicsmagick+in%3Apath&type=Code))  graphicsmagick: multiple vulnerabilities

### kernel (2 issues)
 - [x] [`#704737`](https://lwn.net/Vulnerabilities/704737/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: local privilege escalation (Dirty COW)
 - [x] [`#704714`](https://lwn.net/Vulnerabilities/704714/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: three vulnerabilities

### mariadb (2 issues)
 - [x] [`#705212`](https://lwn.net/Vulnerabilities/705212/) ([search](http://search.nix.gsc.io/?q=mariadb&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mariadb+in%3Apath&type=Code))  mysql: unspecified vulnerability
 - [x] [`#705211`](https://lwn.net/Vulnerabilities/705211/) ([search](http://search.nix.gsc.io/?q=mariadb&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mariadb+in%3Apath&type=Code))  mariadb: multiple unspecified vulnerabilities

### mysql (2 issues)
 - [x] [`#705212`](https://lwn.net/Vulnerabilities/705212/) ([search](http://search.nix.gsc.io/?q=mysql&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mysql+in%3Apath&type=Code))  mysql: unspecified vulnerability
 - [x] [`#705211`](https://lwn.net/Vulnerabilities/705211/) ([search](http://search.nix.gsc.io/?q=mysql&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mysql+in%3Apath&type=Code))  mariadb: multiple unspecified vulnerabilities

### potrace (2 issues)
 - [x] [`#704700`](https://lwn.net/Vulnerabilities/704700/) ([search](http://search.nix.gsc.io/?q=potrace&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=potrace+in%3Apath&type=Code))  potrace: multiple vulnerabilities
 - [x] [`#639578`](https://lwn.net/Vulnerabilities/639578/) ([search](http://search.nix.gsc.io/?q=potrace&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=potrace+in%3Apath&type=Code))  potrace: denial of service

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20078

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 5
Date: Wed, 19 Oct 2016 10:37:58 +0000
Message-ID: <19678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19678
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last hunt](https://github.com/NixOS/nixpkgs/issues/19481).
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
- [X] Update https://github.com/NixOS/nixpkgs/issues/13515 with a
  summary.

Without further ado...
### Assorted (5 issues)
- [x] [`#703329`](https://lwn.net/Vulnerabilities/703329/) ([search](http://search.nix.gsc.io/?q=kde-cli-tools5&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kde-cli-tools5+in%3Apath&type=Code))  kde-cli-tools5: code execution
- [ ] [`#703767`](https://lwn.net/Vulnerabilities/703767/) ([search](http://search.nix.gsc.io/?q=chromium-browser&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chromium-browser+in%3Apath&type=Code))  chromium-browser: multiple vulnerabilities
- [x] [`#559200`](https://lwn.net/Vulnerabilities/559200/) ([search](http://search.nix.gsc.io/?q=python-suds&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=python-suds+in%3Apath&type=Code))  python-suds: symbolic link attack
- [x] [`#703330`](https://lwn.net/Vulnerabilities/703330/) ([search](http://search.nix.gsc.io/?q=tracker&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tracker+in%3Apath&type=Code))  tracker: denial of service
- [x] [`#703467`](https://lwn.net/Vulnerabilities/703467/) ([search](http://search.nix.gsc.io/?q=tiff&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tiff+in%3Apath&type=Code))  tiff: denial of service

---
## Total remaining: 5

---

**Triaged and Resolved Issues**
### Assorted (15 issues)
- [x] [`#703868`](https://lwn.net/Vulnerabilities/703868/) ([search](http://search.nix.gsc.io/?q=quagga&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=quagga+in%3Apath&type=Code))  quagga: stack overrun
- [x] [`#703325`](https://lwn.net/Vulnerabilities/703325/) ([search](http://search.nix.gsc.io/?q=nsd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nsd+in%3Apath&type=Code))  nsd: denial of service
- [x] [`#703862`](https://lwn.net/Vulnerabilities/703862/) ([search](http://search.nix.gsc.io/?q=atomic-openshift&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=atomic-openshift+in%3Apath&type=Code))  atomic-openshift: authentication bypass
- [x] [`#658202`](https://lwn.net/Vulnerabilities/658202/) ([search](http://search.nix.gsc.io/?q=unzip&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=unzip+in%3Apath&type=Code))  unzip: two vulnerabilities
- [x] [`#703866`](https://lwn.net/Vulnerabilities/703866/) ([search](http://search.nix.gsc.io/?q=libarchive&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libarchive+in%3Apath&type=Code))  libarchive: three vulnerabilities
- [x] [`#703328`](https://lwn.net/Vulnerabilities/703328/) ([search](http://search.nix.gsc.io/?q=libgd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libgd+in%3Apath&type=Code))  libgd: denial of service
- [x] [`#703466`](https://lwn.net/Vulnerabilities/703466/) ([search](http://search.nix.gsc.io/?q=ruby&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ruby+in%3Apath&type=Code))  ruby: encrypted ciphertext duplication
- [x] [`#703461`](https://lwn.net/Vulnerabilities/703461/) ([search](http://search.nix.gsc.io/?q=libass&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libass+in%3Apath&type=Code))  libass: three vulnerabilities
- [x] [`#703869`](https://lwn.net/Vulnerabilities/703869/) ([search](http://search.nix.gsc.io/?q=ffmpeg&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ffmpeg+in%3Apath&type=Code))  ffmpeg: multiple vulnerabilities
- [x] [`#703326`](https://lwn.net/Vulnerabilities/703326/) ([search](http://search.nix.gsc.io/?q=bind&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bind+in%3Apath&type=Code))  bind: denial of service
- [x] [`#703607`](https://lwn.net/Vulnerabilities/703607/) ([search](http://search.nix.gsc.io/?q=xen&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xen+in%3Apath&type=Code))  xen: information leak/corruption
- [x] [`#703606`](https://lwn.net/Vulnerabilities/703606/) ([search](http://search.nix.gsc.io/?q=dbus&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=dbus+in%3Apath&type=Code))  dbus: code execution
- [x] [`#703609`](https://lwn.net/Vulnerabilities/703609/) ([search](http://search.nix.gsc.io/?q=derby&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=derby+in%3Apath&type=Code))  derby: information leak
- [x] [`#703324`](https://lwn.net/Vulnerabilities/703324/) ([search](http://search.nix.gsc.io/?q=ghostscript&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ghostscript+in%3Apath&type=Code))  ghostscript: multiple vulnerabilities
- [x] [`#703769`](https://lwn.net/Vulnerabilities/703769/) ([search](http://search.nix.gsc.io/?q=guile&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=guile+in%3Apath&type=Code))  guile: two vulnerabilities
### mpg123 (2 issues)
- [x] [`#703771`](https://lwn.net/Vulnerabilities/703771/) ([search](http://search.nix.gsc.io/?q=mpg123&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mpg123+in%3Apath&type=Code))  mpg123: denial of service
- [x] [`#586336`](https://lwn.net/Vulnerabilities/586336/) ([search](http://search.nix.gsc.io/?q=mpg123&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mpg123+in%3Apath&type=Code))  mpg123: denial of service

## Total done: 17

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19678

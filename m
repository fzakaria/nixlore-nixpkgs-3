From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 9
Date: Wed, 16 Nov 2016 12:45:38 +0000
Message-ID: <20462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20462
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last hunt](https://github.com/NixOS/nixpkgs/issues/20274)

cc: @FRidh, @fpletz, @rasendubi, @NeQuissimus, @joepie91, and @NixOS/security-notifications.

_Note:_ The list of people CC'd on this issue participated in the last
hunt. If you participate on this hunt, I'll cc you on the next one. If
you don't participate in the next one, you won't be CC'd on the one
after that. If you would like to be CC'd on the next hunt. If you
would like to be CC'd on the next hunt, add a comment to the most
recent vulnerability roundup. If you would like to be CC'd on _all_
hunts, leave a comment and tell @grahamc so.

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

 - [x] Review commits since last hunt for backport candidates
 - [x] Update https://github.com/NixOS/nixpkgs/issues/13515 with a
 summary.

Without further ado...

### Assorted (19 issues)
 - [x] [`#669529`](https://lwn.net/Vulnerabilities/669529/) ([search](http://search.nix.gsc.io/?q=libvirt&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libvirt+in%3Apath&type=Code))  libvirt: path traversal
 - [x] [`#706399`](https://lwn.net/Vulnerabilities/706399/) ([search](http://search.nix.gsc.io/?q=monit&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=monit+in%3Apath&type=Code))  monit: cross-site request forgery
 - [x] [`#706117`](https://lwn.net/Vulnerabilities/706117/) ([search](http://search.nix.gsc.io/?q=qemu&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu+in%3Apath&type=Code))  qemu: multiple vulnerabilities
 - [x] [`#706117`](https://lwn.net/Vulnerabilities/706117/) ([search](http://search.nix.gsc.io/?q=qemu-kvm&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu-kvm+in%3Apath&type=Code))  qemu: multiple vulnerabilities
 - [x] [`#706114`](https://lwn.net/Vulnerabilities/706114/) ([search](http://search.nix.gsc.io/?q=dracut&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=dracut+in%3Apath&type=Code))  dracut: information disclosure
 - [x] [`#658311`](https://lwn.net/Vulnerabilities/658311/) ([search](http://search.nix.gsc.io/?q=shutter&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=shutter+in%3Apath&type=Code))  shutter: code execution
 - [x] [`#706397`](https://lwn.net/Vulnerabilities/706397/) ([search](http://search.nix.gsc.io/?q=terminology&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=terminology+in%3Apath&type=Code))  terminology: command execution
 - [x] [`#619813`](https://lwn.net/Vulnerabilities/619813/) ([search](http://search.nix.gsc.io/?q=tnftp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tnftp+in%3Apath&type=Code))  tnftp: command execution
 - [x] [`#706479`](https://lwn.net/Vulnerabilities/706479/) ([search](http://search.nix.gsc.io/?q=tre&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tre+in%3Apath&type=Code))  tre: code execution
 - [x] [`#569768`](https://lwn.net/Vulnerabilities/569768/) ([search](http://search.nix.gsc.io/?q=xinetd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xinetd+in%3Apath&type=Code))  xinetd: privilege escalation/code execution
 - [x] [`#706473`](https://lwn.net/Vulnerabilities/706473/) ([search](http://search.nix.gsc.io/?q=chromium-browser&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chromium-browser+in%3Apath&type=Code))  chromium-browser: multiple vulnerabilities
 - [x] [`#706116`](https://lwn.net/Vulnerabilities/706116/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: two vulnerabilities
 - [x] [`#706478`](https://lwn.net/Vulnerabilities/706478/) ([search](http://search.nix.gsc.io/?q=libgit2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libgit2+in%3Apath&type=Code))  libgit2: unspecified
 - [x] [`#706021`](https://lwn.net/Vulnerabilities/706021/) ([search](http://search.nix.gsc.io/?q=mariadb&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mariadb+in%3Apath&type=Code))  mariadb: unspecified vulnerability
 - [x] [`#706021`](https://lwn.net/Vulnerabilities/706021/) ([search](http://search.nix.gsc.io/?q=mysql&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mysql+in%3Apath&type=Code))  mariadb: unspecified vulnerability
 - [x] [`#706401`](https://lwn.net/Vulnerabilities/706401/) ([search](http://search.nix.gsc.io/?q=mysql-community-server&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mysql-community-server+in%3Apath&type=Code))  mysql-community-server: multiple unspecified vulnerabilities
 - [x] [`#706402`](https://lwn.net/Vulnerabilities/706402/) ([search](http://search.nix.gsc.io/?q=opera&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=opera+in%3Apath&type=Code))  opera: multiple vulnerabilties
 - [x] [`#706400`](https://lwn.net/Vulnerabilities/706400/) ([search](http://search.nix.gsc.io/?q=python-cryptography&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=python-cryptography+in%3Apath&type=Code))  python-cryptography: returns empty byte-string
 - [x] [`#706475`](https://lwn.net/Vulnerabilities/706475/) ([search](http://search.nix.gsc.io/?q=rh-mysql56-mysql&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rh-mysql56-mysql+in%3Apath&type=Code))  rh-mysql56-mysql: privilege escalation

### jasper (2 issues)
 - [x] [`#705673`](https://lwn.net/Vulnerabilities/705673/) ([search](http://search.nix.gsc.io/?q=jasper&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jasper+in%3Apath&type=Code))  jasper: multiple vulnerabilities
 - [x] [`#705824`](https://lwn.net/Vulnerabilities/705824/) ([search](http://search.nix.gsc.io/?q=jasper&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jasper+in%3Apath&type=Code))  jasper: multiple vulnerabilities

### ntp (4 issues)
 - [x] [`#656982`](https://lwn.net/Vulnerabilities/656982/) ([search](http://search.nix.gsc.io/?q=ntp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ntp+in%3Apath&type=Code))  ntp: multiple vulnerabilities
 - [x] [`#661765`](https://lwn.net/Vulnerabilities/661765/) ([search](http://search.nix.gsc.io/?q=ntp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ntp+in%3Apath&type=Code))  ntp: multiple vulnerabilities
 - [x] [`#673451`](https://lwn.net/Vulnerabilities/673451/) ([search](http://search.nix.gsc.io/?q=ntp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ntp+in%3Apath&type=Code))  ntp: missing check for zero originate timestamp
 - [x] [`#674069`](https://lwn.net/Vulnerabilities/674069/) ([search](http://search.nix.gsc.io/?q=ntp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ntp+in%3Apath&type=Code))  ntp: multiple vulnerabilities

### sudo (2 issues)
 - [x] [`#706476`](https://lwn.net/Vulnerabilities/706476/) ([search](http://search.nix.gsc.io/?q=sudo&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=sudo+in%3Apath&type=Code))  sudo: privilege escalation
 - [x] [`#706398`](https://lwn.net/Vulnerabilities/706398/) ([search](http://search.nix.gsc.io/?q=sudo&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=sudo+in%3Apath&type=Code))  sudo: privilege escalation

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20462

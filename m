From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 19
Date: Wed, 25 Jan 2017 11:56:09 +0000
Message-ID: <22128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22128
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last roundup](https://github.com/NixOS/nixpkgs/issues/21967).

cc: @vcunat @the-kenny @7c6f434c @globin @bachp @nlewo @fpletz @NeQuissimus. (nice goup!)

_Note:_ The list of people CC'd on this issue participated in the last
roundup. If you participate on this roundup, I'll cc you on the next
one. If you don't participate in the next one, you won't be CC'd on
the one after that. If you would like to be CC'd on the next roundup,
add a comment to the most recent vulnerability roundup.

Permanent CC's: @joepie91, @phanimahesh, @the-kenny,
@NixOS/security-notifications
If you would like to be CC'd on _all_ roundups (or removed from the
list), open a PR editing
https://github.com/NixOS/security/blob/master/lwnvulns/src/bin/instructions.md.

## Notes on the list
1. The reports have been roughly grouped by the package name. This
   isn't perfect, but is intended to help identify if a whole group
   of reports is resolved already.
2. Some issues will be duplicated, because it affects multiple
   packages. For example, there are sometimes problems that impact
   thunderbird, and firefox. LWN might report in one vulnerability
   "thunderbird firefox". These names have been split to make sure
   both packages get addressed.
3. By each issue is a link to code search for the package name, and
   a Github search by filename. These are to help, but may not return
   results when we do in fact package the software. If a search
   doesn't turn up, please try altering the search criteria or
   looking in nixpkgs manually before asserting we don't have it.
4. This issue is created by https://github.com/NixOS/security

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

 - [x] Run the issue through `reformat` one last time
 - [ ] Review commits since last roundup for backport candidates
 - [ ] Send an update e-mail to nix-security-announce@googlegroups.com
 - [x] Update the database at https://github.com/NixOS/security

Without further ado...

### Assorted (28 issues)
 - [x] [`#712299`](https://lwn.net/Vulnerabilities/712299/) ([search](http://search.nix.gsc.io/?q=ed&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ed+in%3Apath&type=Code))  ed: denial of service
 - [x] [`#712364`](https://lwn.net/Vulnerabilities/712364/) ([search](http://search.nix.gsc.io/?q=gd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gd+in%3Apath&type=Code))  gd: two denial of service flaws
 - [x] [`#712065`](https://lwn.net/Vulnerabilities/712065/) ([search](http://search.nix.gsc.io/?q=libav&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libav+in%3Apath&type=Code))  libav: multiple vulnerabilities
 - [x] [`#640613`](https://lwn.net/Vulnerabilities/640613/) ([search](http://search.nix.gsc.io/?q=ppp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ppp+in%3Apath&type=Code))  ppp: denial of service
 - [x] [`#662269`](https://lwn.net/Vulnerabilities/662269/) ([search](http://search.nix.gsc.io/?q=squid&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=squid+in%3Apath&type=Code))  squid: nonce replay vulnerability
 - [x] [`#711945`](https://lwn.net/Vulnerabilities/711945/) ([search](http://search.nix.gsc.io/?q=webkit2gtk&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=webkit2gtk+in%3Apath&type=Code))  webkit2gtk: multiple vulnerabilities
 - [x] [`#712297`](https://lwn.net/Vulnerabilities/712297/) ([search](http://search.nix.gsc.io/?q=groovy&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=groovy+in%3Apath&type=Code))  groovy: code execution
 - [x] [`#712057`](https://lwn.net/Vulnerabilities/712057/) ([search](http://search.nix.gsc.io/?q=java-1.6.0-sun&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=java-1.6.0-sun+in%3Apath&type=Code))  java: multiple vulnerabilities
 - [x] [`#712058`](https://lwn.net/Vulnerabilities/712058/) ([search](http://search.nix.gsc.io/?q=java-1.7.0-oracle&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=java-1.7.0-oracle+in%3Apath&type=Code))  java: multiple vulnerabilities
 - [x] [`#712059`](https://lwn.net/Vulnerabilities/712059/) ([search](http://search.nix.gsc.io/?q=java-1.8.0-oracle&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=java-1.8.0-oracle+in%3Apath&type=Code))  java: two unspecified vulnerabilities
 - [x] [`#712369`](https://lwn.net/Vulnerabilities/712369/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: privilege escalation
 - [x] [`#712067`](https://lwn.net/Vulnerabilities/712067/) ([search](http://search.nix.gsc.io/?q=mariadb&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mariadb+in%3Apath&type=Code))  mariadb: multiple unspecified vulnerabilities
 - [x] [`#712068`](https://lwn.net/Vulnerabilities/712068/) ([search](http://search.nix.gsc.io/?q=mysql-5.5&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mysql-5.5+in%3Apath&type=Code))  mysql: multiple vulnerabilities
 - [x] [`#712068`](https://lwn.net/Vulnerabilities/712068/) ([search](http://search.nix.gsc.io/?q=mysql-5.7&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mysql-5.7+in%3Apath&type=Code))  mysql: multiple vulnerabilities
 - [x] [`#642649`](https://lwn.net/Vulnerabilities/642649/) ([search](http://search.nix.gsc.io/?q=DirectFB&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=DirectFB+in%3Apath&type=Code))  DirectFB: two vulnerabilities
 - [x] [`#480386`](https://lwn.net/Vulnerabilities/480386/) ([search](http://search.nix.gsc.io/?q=cvs&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=cvs+in%3Apath&type=Code))  cvs: remote code execution
 - [x] [`#644511`](https://lwn.net/Vulnerabilities/644511/) ([search](http://search.nix.gsc.io/?q=dcraw&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=dcraw+in%3Apath&type=Code))  dcraw: denial of service
 - [x] [`#712370`](https://lwn.net/Vulnerabilities/712370/) ([search](http://search.nix.gsc.io/?q=firejail&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=firejail+in%3Apath&type=Code))  firejail: three vulnerabilities
 - [x] [`#712359`](https://lwn.net/Vulnerabilities/712359/) ([search](http://search.nix.gsc.io/?q=hesiod&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=hesiod+in%3Apath&type=Code))  hesiod: two vulnerabilities
 - [x] [`#712300`](https://lwn.net/Vulnerabilities/712300/) ([search](http://search.nix.gsc.io/?q=libnl3&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libnl3+in%3Apath&type=Code))  libnl3: privilege escalation
 - [x] [`#712363`](https://lwn.net/Vulnerabilities/712363/) ([search](http://search.nix.gsc.io/?q=libtiff&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libtiff+in%3Apath&type=Code))  tiff: code execution
 - [x] [`#610398`](https://lwn.net/Vulnerabilities/610398/) ([search](http://search.nix.gsc.io/?q=lua&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=lua+in%3Apath&type=Code))  lua: code execution
 - [x] [`#712060`](https://lwn.net/Vulnerabilities/712060/) ([search](http://search.nix.gsc.io/?q=mapserver&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mapserver+in%3Apath&type=Code))  mapserver: code execution
 - [x] [`#712298`](https://lwn.net/Vulnerabilities/712298/) ([search](http://search.nix.gsc.io/?q=opus&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=opus+in%3Apath&type=Code))  opus: code execution
 - [x] [`#712155`](https://lwn.net/Vulnerabilities/712155/) ([search](http://search.nix.gsc.io/?q=php&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=php+in%3Apath&type=Code))  php: code execution
 - [x] [`#711946`](https://lwn.net/Vulnerabilities/711946/) ([search](http://search.nix.gsc.io/?q=php-PHPMailer&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=php-PHPMailer+in%3Apath&type=Code))  php-PHPMailer: information disclosure
 - [x] [`#712371`](https://lwn.net/Vulnerabilities/712371/) ([search](http://search.nix.gsc.io/?q=t1lib&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=t1lib+in%3Apath&type=Code))  t1lib: code execution
 - [x] [`#712304`](https://lwn.net/Vulnerabilities/712304/) ([search](http://search.nix.gsc.io/?q=xtrabackup&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xtrabackup+in%3Apath&type=Code))  xtrabackup: information disclosure

### qemu (2 issues)
 - [x] [`#712302`](https://lwn.net/Vulnerabilities/712302/) ([search](http://search.nix.gsc.io/?q=qemu&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu+in%3Apath&type=Code))  qemu: denial of service
 - [x] [`#712301`](https://lwn.net/Vulnerabilities/712301/) ([search](http://search.nix.gsc.io/?q=qemu&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=qemu+in%3Apath&type=Code))  qemu: denial of service

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22128

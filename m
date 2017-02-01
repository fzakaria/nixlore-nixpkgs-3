From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 20
Date: Wed, 01 Feb 2017 11:51:34 +0000
Message-ID: <22342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22342
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



The twentieth roundup! We have, together, examined 1,293 issues. A feat to be proud of, to be sure. Thank you, everyone!

---

Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last roundup](https://github.com/NixOS/nixpkgs/issues/22128).

cc: @7c6f434c @NeQuissimus @bachp @vcunat @FRidh.

_Note:_ The list of people CC'd on this issue participated in the last
roundup. If you participate on this roundup, I'll cc you on the next
one. If you don't participate in the next one, you won't be CC'd on
the one after that. If you would like to be CC'd on the next roundup,
add a comment to the most recent vulnerability roundup.

Permanent CC's: @joepie91, @phanimahesh, @the-kenny, @7c6f434c, @k0001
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
 - [x] Review commits since last roundup for backport candidates
 - [x] Send an update e-mail to nix-security-announce@googlegroups.com
 - [x] Update the database at https://github.com/NixOS/security

Without further ado...

### Assorted (30 issues)
 - [x] [`#713059`](https://lwn.net/Vulnerabilities/713059/) ([search](http://search.nix.gsc.io/?q=389-ds-base&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=389-ds-base+in%3Apath&type=Code))  389-ds-base: denial of service
 - [x] [`#591371`](https://lwn.net/Vulnerabilities/591371/) ([search](http://search.nix.gsc.io/?q=asterisk&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=asterisk+in%3Apath&type=Code))  asterisk: two vulnerabilities
 - [x] [`#712801`](https://lwn.net/Vulnerabilities/712801/) ([search](http://search.nix.gsc.io/?q=chromium-browser&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chromium-browser+in%3Apath&type=Code))  chromium-browser: multiple vulnerabilities
 - [x] [`#713054`](https://lwn.net/Vulnerabilities/713054/) ([search](http://search.nix.gsc.io/?q=ghostscript&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ghostscript+in%3Apath&type=Code))  ghostscript: denial of service
 - [x] [`#712664`](https://lwn.net/Vulnerabilities/712664/) ([search](http://search.nix.gsc.io/?q=ming&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ming+in%3Apath&type=Code))  ming: multiple vulnerabilities
 - [x] [`#713145`](https://lwn.net/Vulnerabilities/713145/) ([search](http://search.nix.gsc.io/?q=nagios&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nagios+in%3Apath&type=Code))  nagios: command execution
 - [x] [`#713148`](https://lwn.net/Vulnerabilities/713148/) ([search](http://search.nix.gsc.io/?q=ruby-archive-tar-minitar&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ruby-archive-tar-minitar+in%3Apath&type=Code))  ruby-archive-tar-minitar: file overwrites
 - [x] [`#713146`](https://lwn.net/Vulnerabilities/713146/) ([search](http://search.nix.gsc.io/?q=libarchive&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libarchive+in%3Apath&type=Code))  libarchive: denial of service
 - [x] [`#713050`](https://lwn.net/Vulnerabilities/713050/) ([search](http://search.nix.gsc.io/?q=libgd2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libgd2+in%3Apath&type=Code))  libgd2: two vulnerabilities
 - [x] [`#713153`](https://lwn.net/Vulnerabilities/713153/) ([search](http://search.nix.gsc.io/?q=virtualbox&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=virtualbox+in%3Apath&type=Code))  virtualbox: multiple vulnerabilities
 - [x] [`#713055`](https://lwn.net/Vulnerabilities/713055/) ([search](http://search.nix.gsc.io/?q=ffmpeg&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ffmpeg+in%3Apath&type=Code))  ffmpeg: two vulnerabilities
 - [x] [`#713043`](https://lwn.net/Vulnerabilities/713043/) ([search](http://search.nix.gsc.io/?q=lib32-openssl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=lib32-openssl+in%3Apath&type=Code))  lib32-openssl: three vulnerabilities
 - [x] [`#712803`](https://lwn.net/Vulnerabilities/712803/) ([search](http://search.nix.gsc.io/?q=libxpm&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libxpm+in%3Apath&type=Code))  libxpm: code execution
 - [x] [`#712499`](https://lwn.net/Vulnerabilities/712499/) ([search](http://search.nix.gsc.io/?q=oracle-jre-bin&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=oracle-jre-bin+in%3Apath&type=Code))  oracle-jre-bin: insufficient sandboxing
 - [x] [`#713062`](https://lwn.net/Vulnerabilities/713062/) ([search](http://search.nix.gsc.io/?q=shadow-utils&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=shadow-utils+in%3Apath&type=Code))  shadow-utils: two vulnerabilities
 - [x] [`#713051`](https://lwn.net/Vulnerabilities/713051/) ([search](http://search.nix.gsc.io/?q=tiff3&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tiff3+in%3Apath&type=Code))  tiff3: invalid tiff files
 - [x] [`#712666`](https://lwn.net/Vulnerabilities/712666/) ([search](http://search.nix.gsc.io/?q=tigervnc&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tigervnc+in%3Apath&type=Code))  tigervnc: code execution
 - [x] [`#713052`](https://lwn.net/Vulnerabilities/713052/) ([search](http://search.nix.gsc.io/?q=zoneminder&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=zoneminder+in%3Apath&type=Code))  zoneminder: information leak, authentication bypass
 - [x] [`#592675`](https://lwn.net/Vulnerabilities/592675/) ([search](http://search.nix.gsc.io/?q=a2ps&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=a2ps+in%3Apath&type=Code))  a2ps: multiple vulnerabilities
 - [x] [`#712493`](https://lwn.net/Vulnerabilities/712493/) ([search](http://search.nix.gsc.io/?q=boomaga&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=boomaga+in%3Apath&type=Code))  boomaga: wrong permissions
 - [x] [`#712494`](https://lwn.net/Vulnerabilities/712494/) ([search](http://search.nix.gsc.io/?q=fedmsg&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=fedmsg+in%3Apath&type=Code))  fedmsg: insufficient signature validation
 - [x] [`#713053`](https://lwn.net/Vulnerabilities/713053/) ([search](http://search.nix.gsc.io/?q=flatpak&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=flatpak+in%3Apath&type=Code))  flatpak: sandbox escape
 - [x] [`#713049`](https://lwn.net/Vulnerabilities/713049/) ([search](http://search.nix.gsc.io/?q=imagemagick&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=imagemagick+in%3Apath&type=Code))  imagemagick: multiple vulnerabilities
 - [x] [`#712802`](https://lwn.net/Vulnerabilities/712802/) ([search](http://search.nix.gsc.io/?q=puppet-swift&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=puppet-swift+in%3Apath&type=Code))  puppet-swift: information disclosure
 - [x] [`#651775`](https://lwn.net/Vulnerabilities/651775/) ([search](http://search.nix.gsc.io/?q=squashfs-tools&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=squashfs-tools+in%3Apath&type=Code))  squashfs-tools: two vulnerabilities
 - [x] [`#712501`](https://lwn.net/Vulnerabilities/712501/) ([search](http://search.nix.gsc.io/?q=systemd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=systemd+in%3Apath&type=Code))  systemd: privilege escalation
 - [x] [`#712496`](https://lwn.net/Vulnerabilities/712496/) ([search](http://search.nix.gsc.io/?q=w3m&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=w3m+in%3Apath&type=Code))  w3m: unspecified
 - [x] [`#712498`](https://lwn.net/Vulnerabilities/712498/) ([search](http://search.nix.gsc.io/?q=xemacs-packages-extra&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xemacs-packages-extra+in%3Apath&type=Code))  xemacs-packages-extra: unspecified
 - [x] [`#713061`](https://lwn.net/Vulnerabilities/713061/) ([search](http://search.nix.gsc.io/?q=mbedtls&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mbedtls+in%3Apath&type=Code))  mbedtls: two vulnerabilities
 - [x] [`#713047`](https://lwn.net/Vulnerabilities/713047/) ([search](http://search.nix.gsc.io/?q=tcpdump&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tcpdump+in%3Apath&type=Code))  tcpdump: multiple vulnerabilities

### ansible (2 issues)
 - [x] [`#712658`](https://lwn.net/Vulnerabilities/712658/) ([search](http://search.nix.gsc.io/?q=ansible&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ansible+in%3Apath&type=Code))  ansible: code execution
 - [x] [`#712665`](https://lwn.net/Vulnerabilities/712665/) ([search](http://search.nix.gsc.io/?q=ansible&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ansible+in%3Apath&type=Code))  ansible: password change botch

### firefox (2 issues)
 - [x] [`#713036`](https://lwn.net/Vulnerabilities/713036/) ([search](http://search.nix.gsc.io/?q=firefox&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=firefox+in%3Apath&type=Code))  mozilla: multiple vulnerabilities
 - [x] [`#712491`](https://lwn.net/Vulnerabilities/712491/) ([search](http://search.nix.gsc.io/?q=firefox&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=firefox+in%3Apath&type=Code))  mozilla: multiple vulnerabilities

### kernel (2 issues)
 - [x] [`#713154`](https://lwn.net/Vulnerabilities/713154/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: two vulnerabilities
 - [x] [`#713150`](https://lwn.net/Vulnerabilities/713150/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: multiple vulnerabilities

### openssl (3 issues)
 - [x] [`#713046`](https://lwn.net/Vulnerabilities/713046/) ([search](http://search.nix.gsc.io/?q=openssl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openssl+in%3Apath&type=Code))  openssl: two vulnerabilities
 - [x] [`#713043`](https://lwn.net/Vulnerabilities/713043/) ([search](http://search.nix.gsc.io/?q=openssl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openssl+in%3Apath&type=Code))  lib32-openssl: three vulnerabilities
 - [x] [`#666889`](https://lwn.net/Vulnerabilities/666889/) ([search](http://search.nix.gsc.io/?q=openssl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openssl+in%3Apath&type=Code))  openssl: multiple vulnerabilities

### seamonkey (2 issues)
 - [x] [`#713036`](https://lwn.net/Vulnerabilities/713036/) ([search](http://search.nix.gsc.io/?q=seamonkey&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=seamonkey+in%3Apath&type=Code))  mozilla: multiple vulnerabilities
 - [x] [`#712491`](https://lwn.net/Vulnerabilities/712491/) ([search](http://search.nix.gsc.io/?q=seamonkey&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=seamonkey+in%3Apath&type=Code))  mozilla: multiple vulnerabilities

### thunderbird (2 issues)
 - [x] [`#713036`](https://lwn.net/Vulnerabilities/713036/) ([search](http://search.nix.gsc.io/?q=thunderbird&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=thunderbird+in%3Apath&type=Code))  mozilla: multiple vulnerabilities
 - [x] [`#712491`](https://lwn.net/Vulnerabilities/712491/) ([search](http://search.nix.gsc.io/?q=thunderbird&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=thunderbird+in%3Apath&type=Code))  mozilla: multiple vulnerabilities

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22342

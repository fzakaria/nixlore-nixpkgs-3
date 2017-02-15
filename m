From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 22
Date: Wed, 15 Feb 2017 12:39:53 +0000
Message-ID: <22826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22826
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last roundup](https://github.com/NixOS/nixpkgs/issues/22549).

cc: @peterhoeg @NeQuissimus @nlewo @vcunat @7c6f434c @LnL7 @fpletz @joachifm .

_Note:_ The list of people CC'd on this issue participated in the last
roundup. If you participate on this roundup, I'll cc you on the next
one. If you don't participate in the next one, you won't be CC'd on
the one after that. If you would like to be CC'd on the next roundup,
add a comment to the most recent vulnerability roundup.

Permanent CC's: @joepie91, @phanimahesh, @the-kenny, @7c6f434c, @k0001, @peterhoeg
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

### Assorted (23 issues)
 - [x] [`#713991`](https://lwn.net/Vulnerabilities/713991/) ([search](http://search.nix.gsc.io/?q=calibre&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=calibre+in%3Apath&type=Code))  calibre: information leak
 - [x] [`#714502`](https://lwn.net/Vulnerabilities/714502/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: two vulnerabilities
 - [x] [`#714430`](https://lwn.net/Vulnerabilities/714430/) ([search](http://search.nix.gsc.io/?q=libxml2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libxml2+in%3Apath&type=Code))  libxml2: denial of service
 - [x] [`#714504`](https://lwn.net/Vulnerabilities/714504/) ([search](http://search.nix.gsc.io/?q=netpbm&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=netpbm+in%3Apath&type=Code))  netpbm: three vulnerabilities
 - [x] [`#714262`](https://lwn.net/Vulnerabilities/714262/) ([search](http://search.nix.gsc.io/?q=quagga&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=quagga+in%3Apath&type=Code))  quagga: denial of service
 - [x] [`#714500`](https://lwn.net/Vulnerabilities/714500/) ([search](http://search.nix.gsc.io/?q=tomcat7&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tomcat7+in%3Apath&type=Code))  tomcat: denial of service
 - [x] [`#714500`](https://lwn.net/Vulnerabilities/714500/) ([search](http://search.nix.gsc.io/?q=tomcat8&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tomcat8+in%3Apath&type=Code))  tomcat: denial of service
 - [x] [`#714423`](https://lwn.net/Vulnerabilities/714423/) ([search](http://search.nix.gsc.io/?q=kdenetwork-kopete&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kdenetwork-kopete+in%3Apath&type=Code))  kdenetwork-kopete: social engineering attacks
 - [x] [`#714257`](https://lwn.net/Vulnerabilities/714257/) ([search](http://search.nix.gsc.io/?q=mysql-5.5&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mysql-5.5+in%3Apath&type=Code))  mysql: code execution
 - [x] [`#714127`](https://lwn.net/Vulnerabilities/714127/) ([search](http://search.nix.gsc.io/?q=redis&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=redis+in%3Apath&type=Code))  redis: two vulnerabilities
 - [x] [`#714431`](https://lwn.net/Vulnerabilities/714431/) ([search](http://search.nix.gsc.io/?q=tigervnc&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tigervnc+in%3Apath&type=Code))  tigervnc: denial of service
 - [x] [`#714124`](https://lwn.net/Vulnerabilities/714124/) ([search](http://search.nix.gsc.io/?q=viewvc&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=viewvc+in%3Apath&type=Code))  viewvc: cross-site scripting
 - [x] [`#714424`](https://lwn.net/Vulnerabilities/714424/) ([search](http://search.nix.gsc.io/?q=webkit2gtk&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=webkit2gtk+in%3Apath&type=Code))  webkit2gtk: multiple vulnerabilities
 - [x] [`#714256`](https://lwn.net/Vulnerabilities/714256/) ([search](http://search.nix.gsc.io/?q=bind&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bind+in%3Apath&type=Code))  bind: denial of service
 - [x] [`#714126`](https://lwn.net/Vulnerabilities/714126/) ([search](http://search.nix.gsc.io/?q=bitlbee&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bitlbee+in%3Apath&type=Code))  bitlbee: denial of service
 - [x] [`#713992`](https://lwn.net/Vulnerabilities/713992/) ([search](http://search.nix.gsc.io/?q=gnome-boxes&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gnome-boxes+in%3Apath&type=Code))  gnome-boxes: password disclosure
 - [x] [`#580396`](https://lwn.net/Vulnerabilities/580396/) ([search](http://search.nix.gsc.io/?q=graphviz&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=graphviz+in%3Apath&type=Code))  graphviz: multiple vulnerabilities
 - [x] [`#714260`](https://lwn.net/Vulnerabilities/714260/) ([search](http://search.nix.gsc.io/?q=gtk-vnc&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gtk-vnc+in%3Apath&type=Code))  gtk-vnc
 - [x] [`#713996`](https://lwn.net/Vulnerabilities/713996/) ([search](http://search.nix.gsc.io/?q=irssi&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=irssi+in%3Apath&type=Code))  irssi: memory leak
 - [x] [`#624311`](https://lwn.net/Vulnerabilities/624311/) ([search](http://search.nix.gsc.io/?q=lsyncd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=lsyncd+in%3Apath&type=Code))  lsyncd: command injection
 - [x] [`#714263`](https://lwn.net/Vulnerabilities/714263/) ([search](http://search.nix.gsc.io/?q=nova-lxd&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nova-lxd+in%3Apath&type=Code))  nova-lxd: access restriction bypass
 - [x] [`#714505`](https://lwn.net/Vulnerabilities/714505/) ([search](http://search.nix.gsc.io/?q=openssl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openssl+in%3Apath&type=Code))  openssl: information disclosure
 - [x] [`#714427`](https://lwn.net/Vulnerabilities/714427/) ([search](http://search.nix.gsc.io/?q=vim&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=vim+in%3Apath&type=Code))  vim: buffer overflow

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22826

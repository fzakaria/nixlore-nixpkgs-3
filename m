From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 16
Date: Wed, 04 Jan 2017 12:52:25 +0000
Message-ID: <21642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21642
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last roundup](https://github.com/NixOS/nixpkgs/issues/21457).

cc: @7c6f434c @LnL7 @nlewo @vcunat.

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
 - [x] Review commits since last roundup for backport candidates
 - [x] Send an update e-mail to nix-security-announce@googlegroups.com
 - [x] Update the database at https://github.com/NixOS/security

Without further ado...

### Assorted (30 issues)
 - [x] [`#710484`](https://lwn.net/Vulnerabilities/710484/) ([search](http://search.nix.gsc.io/?q=bash&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bash+in%3Apath&type=Code))  bash: code execution
 - [x] [`#710286`](https://lwn.net/Vulnerabilities/710286/) ([search](http://search.nix.gsc.io/?q=openjpeg2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openjpeg2+in%3Apath&type=Code))  openjpeg2: multiple vulnerabilities
 - [x] [`#710478`](https://lwn.net/Vulnerabilities/710478/) ([search](http://search.nix.gsc.io/?q=python-crypto&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=python-crypto+in%3Apath&type=Code))  python-crypto: denial of service
 - [x] [`#710356`](https://lwn.net/Vulnerabilities/710356/) ([search](http://search.nix.gsc.io/?q=smack&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=smack+in%3Apath&type=Code))  smack: TLS bypass
 - [x] [`#710358`](https://lwn.net/Vulnerabilities/710358/) ([search](http://search.nix.gsc.io/?q=tracker&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tracker+in%3Apath&type=Code))  tracker: adding sandboxing
 - [x] [`#710363`](https://lwn.net/Vulnerabilities/710363/) ([search](http://search.nix.gsc.io/?q=gstreamer-plugins-good&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gstreamer-plugins-good+in%3Apath&type=Code))  gstreamer-plugins-good: code execution
 - [x] [`#710480`](https://lwn.net/Vulnerabilities/710480/) ([search](http://search.nix.gsc.io/?q=cxf&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=cxf+in%3Apath&type=Code))  cxf: two vulnerabilities
 - [x] [`#710486`](https://lwn.net/Vulnerabilities/710486/) ([search](http://search.nix.gsc.io/?q=cyassl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=cyassl+in%3Apath&type=Code))  cyassl: multiple vulnerabilities
 - [x] [`#710281`](https://lwn.net/Vulnerabilities/710281/) ([search](http://search.nix.gsc.io/?q=js-jquery&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=js-jquery+in%3Apath&type=Code))  js-jquery: cross-site scripting
 - [x] [`#710475`](https://lwn.net/Vulnerabilities/710475/) ([search](http://search.nix.gsc.io/?q=libphp-phpmailer&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libphp-phpmailer+in%3Apath&type=Code))  libphp-phpmailer: code execution
 - [x] [`#624315`](https://lwn.net/Vulnerabilities/624315/) ([search](http://search.nix.gsc.io/?q=mod-wsgi&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mod-wsgi+in%3Apath&type=Code))  mod-wsgi: privilege escalation
 - [x] [`#710282`](https://lwn.net/Vulnerabilities/710282/) ([search](http://search.nix.gsc.io/?q=nagios-plugins&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nagios-plugins+in%3Apath&type=Code))  nagios-plugins: multiple vulnerabilities
 - [x] [`#710482`](https://lwn.net/Vulnerabilities/710482/) ([search](http://search.nix.gsc.io/?q=php-zendframework-zend-mail&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=php-zendframework-zend-mail+in%3Apath&type=Code))  php-zendframework-zend-mail: parameter injection
 - [x] [`#710477`](https://lwn.net/Vulnerabilities/710477/) ([search](http://search.nix.gsc.io/?q=postgresql-common&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=postgresql-common+in%3Apath&type=Code))  postgresql-common: file overwrites
 - [x] [`#710283`](https://lwn.net/Vulnerabilities/710283/) ([search](http://search.nix.gsc.io/?q=python-wikitcms&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=python-wikitcms+in%3Apath&type=Code))  python-wikitcms: code execution
 - [x] [`#710483`](https://lwn.net/Vulnerabilities/710483/) ([search](http://search.nix.gsc.io/?q=springframework&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=springframework+in%3Apath&type=Code))  springframework: directory traversal
 - [x] [`#710485`](https://lwn.net/Vulnerabilities/710485/) ([search](http://search.nix.gsc.io/?q=chicken&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=chicken+in%3Apath&type=Code))  chicken: two vulnerabilities
 - [x] [`#632571`](https://lwn.net/Vulnerabilities/632571/) ([search](http://search.nix.gsc.io/?q=e2fsprogs&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=e2fsprogs+in%3Apath&type=Code))  e2fsprogs: code execution
 - [x] [`#710285`](https://lwn.net/Vulnerabilities/710285/) ([search](http://search.nix.gsc.io/?q=firejail-lts&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=firejail-lts+in%3Apath&type=Code))  firejail-lts: denial of service
 - [x] [`#710362`](https://lwn.net/Vulnerabilities/710362/) ([search](http://search.nix.gsc.io/?q=irc-otr&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=irc-otr+in%3Apath&type=Code))  irc-otr: information disclosure
 - [x] [`#710476`](https://lwn.net/Vulnerabilities/710476/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: three vulnerabilities
 - [x] [`#710487`](https://lwn.net/Vulnerabilities/710487/) ([search](http://search.nix.gsc.io/?q=libarchive&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libarchive+in%3Apath&type=Code))  libarchive: denial of service
 - [x] [`#710481`](https://lwn.net/Vulnerabilities/710481/) ([search](http://search.nix.gsc.io/?q=libpng&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libpng+in%3Apath&type=Code))  libpng: NULL dereference bug
 - [x] [`#604237`](https://lwn.net/Vulnerabilities/604237/) ([search](http://search.nix.gsc.io/?q=lzo&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=lzo+in%3Apath&type=Code))  lzo: denial of service/possible code execution
 - [x] [`#710489`](https://lwn.net/Vulnerabilities/710489/) ([search](http://search.nix.gsc.io/?q=mariadb&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mariadb+in%3Apath&type=Code))  mariadb: multiple unspecified vulnerabilities
 - [x] [`#623865`](https://lwn.net/Vulnerabilities/623865/) ([search](http://search.nix.gsc.io/?q=mutt&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mutt+in%3Apath&type=Code))  mutt: denial of service
 - [x] [`#710489`](https://lwn.net/Vulnerabilities/710489/) ([search](http://search.nix.gsc.io/?q=mysql&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mysql+in%3Apath&type=Code))  mariadb: multiple unspecified vulnerabilities
 - [x] [`#710278`](https://lwn.net/Vulnerabilities/710278/) ([search](http://search.nix.gsc.io/?q=openfire&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openfire+in%3Apath&type=Code))  openfire: multiple vulnerabilities
 - [x] [`#710490`](https://lwn.net/Vulnerabilities/710490/) ([search](http://search.nix.gsc.io/?q=pillow&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=pillow+in%3Apath&type=Code))  pillow: heap-based buffer overflow
 - [x] [`#629994`](https://lwn.net/Vulnerabilities/629994/) ([search](http://search.nix.gsc.io/?q=xdg-utils&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xdg-utils+in%3Apath&type=Code))  xdg-utils: command execution

### curl (2 issues)
 - [x] [`#710474`](https://lwn.net/Vulnerabilities/710474/) ([search](http://search.nix.gsc.io/?q=curl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=curl+in%3Apath&type=Code))  curl: information leak
 - [x] [`#710279`](https://lwn.net/Vulnerabilities/710279/) ([search](http://search.nix.gsc.io/?q=curl&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=curl+in%3Apath&type=Code))  curl: buffer overflow

### xen (2 issues)
 - [x] [`#710491`](https://lwn.net/Vulnerabilities/710491/) ([search](http://search.nix.gsc.io/?q=xen&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xen+in%3Apath&type=Code))  xen: denial of service
 - [x] [`#710284`](https://lwn.net/Vulnerabilities/710284/) ([search](http://search.nix.gsc.io/?q=xen&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xen+in%3Apath&type=Code))  xen: denial of service

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21642

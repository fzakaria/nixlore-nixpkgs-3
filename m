From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 14
Date: Mon, 19 Dec 2016 22:05:31 +0000
Message-ID: <21289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21289
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last roundup](https://github.com/NixOS/nixpkgs/issues/21142)

This roundup is different from previous' due to Christmas: http://lists.science.uu.nl/pipermail/nix-dev/2016-December/022367.html

I will update this issue tomorrow and Wednesday with new issues.

cc: @NeQuissimus @bachp @domenkozar @makefu.

_Note:_ The list of people CC'd on this issue participated in the last
roundup. If you participate on this roundup, I'll cc you on the next
one. If you don't participate in the next one, you won't be CC'd on
the one after that. If you would like to be CC'd on the next roundup,
add a comment to the most recent vulnerability roundup.
If you would like to be CC'd on _all_ roundups, leave a comment and
tell @grahamc so.

Permanent CC's: @joepie91, @phanimahesh, @NixOS/security-notifications
(if you no longer want to be CC'd, ask to be removed from this list)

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


### Assorted (18 issues)
 - [ ] [`#709844`](https://lwn.net/Vulnerabilities/709844/) ([search](http://search.nix.gsc.io/?q=ceph&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ceph+in%3Apath&type=Code))  ceph: denial of service
 - [ ] [`#709839`](https://lwn.net/Vulnerabilities/709839/) ([search](http://search.nix.gsc.io/?q=gstreamer-plugins-good&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gstreamer-plugins-good+in%3Apath&type=Code))  gstreamer-plugins-good: denial of service
 - [x] [`#709841`](https://lwn.net/Vulnerabilities/709841/) ([search](http://search.nix.gsc.io/?q=flightgear&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=flightgear+in%3Apath&type=Code))  flightgear: file overwrites
 - [x] [`#709146`](https://lwn.net/Vulnerabilities/709146/) ([search](http://search.nix.gsc.io/?q=python-html5lib&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=python-html5lib+in%3Apath&type=Code))  python-html5lib: cross-site scripting
 - [x] [`#709843`](https://lwn.net/Vulnerabilities/709843/) ([search](http://search.nix.gsc.io/?q=dcmtk&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=dcmtk+in%3Apath&type=Code))  dcmtk: buffer overflows/underflows
 - [x] [`#709842`](https://lwn.net/Vulnerabilities/709842/) ([search](http://search.nix.gsc.io/?q=python-bottle&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=python-bottle+in%3Apath&type=Code))  python-bottle: CRLF attacks
 - [x] [`#709847`](https://lwn.net/Vulnerabilities/709847/) ([search](http://search.nix.gsc.io/?q=zlib&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=zlib+in%3Apath&type=Code))  zlib: multiple vulnerabilities
 - [x] [`#709745`](https://lwn.net/Vulnerabilities/709745/) ([search](http://search.nix.gsc.io/?q=openjpeg2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openjpeg2+in%3Apath&type=Code))  openjpeg2: two vulnerabilities
 - [x] [`#709743`](https://lwn.net/Vulnerabilities/709743/) ([search](http://search.nix.gsc.io/?q=freeipa&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=freeipa+in%3Apath&type=Code))  freeipa: two vulnerabilities
 - [x] [`#709664`](https://lwn.net/Vulnerabilities/709664/) ([search](http://search.nix.gsc.io/?q=most&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=most+in%3Apath&type=Code))  most: command execution
 - [x] [`#709666`](https://lwn.net/Vulnerabilities/709666/) ([search](http://search.nix.gsc.io/?q=nagios&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nagios+in%3Apath&type=Code))  nagios: two vulnerabilities
 - [x] [`#709742`](https://lwn.net/Vulnerabilities/709742/) ([search](http://search.nix.gsc.io/?q=tor&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tor+in%3Apath&type=Code))  tor: denial of service
 - [x] [`#709363`](https://lwn.net/Vulnerabilities/709363/) ([search](http://search.nix.gsc.io/?q=apport&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=apport+in%3Apath&type=Code))  apport: three vulnerabilities
 - [x] [`#709149`](https://lwn.net/Vulnerabilities/709149/) ([search](http://search.nix.gsc.io/?q=apt&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=apt+in%3Apath&type=Code))  apt: code execution
 - [x] [`#709669`](https://lwn.net/Vulnerabilities/709669/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: out of bounds stack read
 - [x] [`#709466`](https://lwn.net/Vulnerabilities/709466/) ([search](http://search.nix.gsc.io/?q=libupnp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libupnp+in%3Apath&type=Code))  libupnp: code execution
 - [x] [`#709661`](https://lwn.net/Vulnerabilities/709661/) ([search](http://search.nix.gsc.io/?q=samba&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=samba+in%3Apath&type=Code))  samba: three vulnerabilities
 - [x] [`#709162`](https://lwn.net/Vulnerabilities/709162/) ([search](http://search.nix.gsc.io/?q=w3m&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=w3m+in%3Apath&type=Code))  w3m: multiple vulnerabilities

### firefox (3 issues)
 - [x] [`#709468`](https://lwn.net/Vulnerabilities/709468/) ([search](http://search.nix.gsc.io/?q=firefox&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=firefox+in%3Apath&type=Code))  firefox: denial of service
 - [x] [`#709140`](https://lwn.net/Vulnerabilities/709140/) ([search](http://search.nix.gsc.io/?q=firefox&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=firefox+in%3Apath&type=Code))  mozilla: multiple vulnerabilities
 - [x] [`#709141`](https://lwn.net/Vulnerabilities/709141/) ([search](http://search.nix.gsc.io/?q=firefox&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=firefox+in%3Apath&type=Code))  mozilla: multiple vulnerabilities

### game-music-emu (2 issues)
 - [x] [`#709663`](https://lwn.net/Vulnerabilities/709663/) ([search](http://search.nix.gsc.io/?q=game-music-emu&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=game-music-emu+in%3Apath&type=Code))  game-music-emu: multiple vulnerabilities
 - [x] [`#709341`](https://lwn.net/Vulnerabilities/709341/) ([search](http://search.nix.gsc.io/?q=game-music-emu&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=game-music-emu+in%3Apath&type=Code))  game-music-emu: code execution

### kernel (2 issues)
 - [x] [`#709853`](https://lwn.net/Vulnerabilities/709853/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: code execution
 - [x] [`#709851`](https://lwn.net/Vulnerabilities/709851/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: two vulnerabilities

### tomcat (2 issues)
 - [x] [`#709662`](https://lwn.net/Vulnerabilities/709662/) ([search](http://search.nix.gsc.io/?q=tomcat&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tomcat+in%3Apath&type=Code))  tomcat: two vulnerabilities
 - [x] [`#709342`](https://lwn.net/Vulnerabilities/709342/) ([search](http://search.nix.gsc.io/?q=tomcat&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tomcat+in%3Apath&type=Code))  tomcat: denial of service

### xen (2 issues)
 - [x] [`#709746`](https://lwn.net/Vulnerabilities/709746/) ([search](http://search.nix.gsc.io/?q=xen&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xen+in%3Apath&type=Code))  xen: information leak
 - [x] [`#709670`](https://lwn.net/Vulnerabilities/709670/) ([search](http://search.nix.gsc.io/?q=xen&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=xen+in%3Apath&type=Code))  xen: multiple vulnerabilities

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21289

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 17
Date: Wed, 11 Jan 2017 11:51:18 +0000
Message-ID: <21803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21803
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last roundup](https://github.com/NixOS/nixpkgs/issues/21642).

cc: @7c6f434c @FRidh @fpletz @vcunat.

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
 - [x] Be sure graham applied the jasper patch
 - [x] Run the issue through `reformat` one last time
 - [x] Review commits since last roundup for backport candidates
 - [x] Send an update e-mail to nix-security-announce@googlegroups.com
 - [x] Update the database at https://github.com/NixOS/security

Without further ado...

### Assorted (22 issues)
 - [x] [`#710900`](https://lwn.net/Vulnerabilities/710900/) ([search](http://search.nix.gsc.io/?q=kopete&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kopete+in%3Apath&type=Code))  kopete: encryption botch
 - [x] [`#711187`](https://lwn.net/Vulnerabilities/711187/) ([search](http://search.nix.gsc.io/?q=nvidia304&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nvidia304+in%3Apath&type=Code))  nvidia304, nvidia340: denial of service
 - [x] [`#710896`](https://lwn.net/Vulnerabilities/710896/) ([search](http://search.nix.gsc.io/?q=flac&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=flac+in%3Apath&type=Code))  flac: three vulnerabilities
 - [x] [`#711047`](https://lwn.net/Vulnerabilities/711047/) ([search](http://search.nix.gsc.io/?q=icoutils&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=icoutils+in%3Apath&type=Code))  icoutils: code execution
 - [x] [`#711186`](https://lwn.net/Vulnerabilities/711186/) ([search](http://search.nix.gsc.io/?q=libtiff&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libtiff+in%3Apath&type=Code))  libtiff: XML External Entity (XXE) attacks
 - [x] [`#710627`](https://lwn.net/Vulnerabilities/710627/) ([search](http://search.nix.gsc.io/?q=libvncserver&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libvncserver+in%3Apath&type=Code))  libvncserver: two vulnerabilities
 - [x] [`#711187`](https://lwn.net/Vulnerabilities/711187/) ([search](http://search.nix.gsc.io/?q=nvidia340&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=nvidia340+in%3Apath&type=Code))  nvidia304, nvidia340: denial of service
 - [x] [`#711050`](https://lwn.net/Vulnerabilities/711050/) ([search](http://search.nix.gsc.io/?q=sway&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=sway+in%3Apath&type=Code))  sway: unspecified
 - [x] [`#710628`](https://lwn.net/Vulnerabilities/710628/) ([search](http://search.nix.gsc.io/?q=borgbackup&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=borgbackup+in%3Apath&type=Code))  borgbackup: two vulnerabilities
 - [x] [`#709985`](https://lwn.net/Vulnerabilities/709985/) ([search](http://search.nix.gsc.io/?q=dovecot&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=dovecot+in%3Apath&type=Code))  dovecot: denial of service
 - [x] [`#652799`](https://lwn.net/Vulnerabilities/652799/) ([search](http://search.nix.gsc.io/?q=hplip&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=hplip+in%3Apath&type=Code))  hplip: man-in-the-middle attack
 - [x] [`#711189`](https://lwn.net/Vulnerabilities/711189/) ([search](http://search.nix.gsc.io/?q=irssi&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=irssi+in%3Apath&type=Code))  irssi: multiple vulnerabilities
 - [x] [`#711059`](https://lwn.net/Vulnerabilities/711059/) ([search](http://search.nix.gsc.io/?q=jasper&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jasper+in%3Apath&type=Code))  jasper: three vulnerabilities
 - [x] [`#710626`](https://lwn.net/Vulnerabilities/710626/) ([search](http://search.nix.gsc.io/?q=pcsclite&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=pcsclite+in%3Apath&type=Code))  pcsclite: privilege escalation
 - [x] [`#711049`](https://lwn.net/Vulnerabilities/711049/) ([search](http://search.nix.gsc.io/?q=php-swiftmailer&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=php-swiftmailer+in%3Apath&type=Code))  php-swiftmailer: code execution
 - [x] [`#711051`](https://lwn.net/Vulnerabilities/711051/) ([search](http://search.nix.gsc.io/?q=php7&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=php7+in%3Apath&type=Code))  php7: denial of service
 - [x] [`#710895`](https://lwn.net/Vulnerabilities/710895/) ([search](http://search.nix.gsc.io/?q=puppet-tripleo&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=puppet-tripleo+in%3Apath&type=Code))  puppet-tripleo: access restriction bypass
 - [x] [`#711055`](https://lwn.net/Vulnerabilities/711055/) ([search](http://search.nix.gsc.io/?q=syncthing&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=syncthing+in%3Apath&type=Code))  syncthing: two vulnerabilities
 - [x] [`#711055`](https://lwn.net/Vulnerabilities/711055/) ([search](http://search.nix.gsc.io/?q=syncthing-gtk&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=syncthing-gtk+in%3Apath&type=Code))  syncthing: two vulnerabilities
 - [x] [`#710898`](https://lwn.net/Vulnerabilities/710898/) ([search](http://search.nix.gsc.io/?q=tinymce&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tinymce+in%3Apath&type=Code))  tinymce: cross-site scripting
 - [x] [`#711048`](https://lwn.net/Vulnerabilities/711048/) ([search](http://search.nix.gsc.io/?q=tomcat&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=tomcat+in%3Apath&type=Code))  tomcat: information disclosure
 - [x] [`#710899`](https://lwn.net/Vulnerabilities/710899/) ([search](http://search.nix.gsc.io/?q=unrtf&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=unrtf+in%3Apath&type=Code))  unrtf: code execution
 - [ ] [`#710286`](https://lwn.net/Vulnerabilities/710286/) ([search](http://search.nix.gsc.io/?q=openjpeg2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openjpeg2+in%3Apath&type=Code))  openjpeg2: multiple vulnerabilities

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21803

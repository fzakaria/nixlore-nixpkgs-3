From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability Roundup 21
Date: Wed, 08 Feb 2017 12:03:12 +0000
Message-ID: <22549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22549
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Here are all the vulnerabilities from https://lwn.net/Vulnerabilities
since our [last roundup](https://github.com/NixOS/nixpkgs/issues/22342).

cc: @nlewo @7c6f434c @bachp @vcunat @peterhoeg @fpletz @Szczyp @NeQuissimus @obadz @joachifm @shlevy.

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

### Assorted (27 issues)
 - [x] [`#713779`](https://lwn.net/Vulnerabilities/713779/) ([search](http://search.nix.gsc.io/?q=epiphany&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=epiphany+in%3Apath&type=Code))  epiphany: multiple vulnerabilities
 - [x] [`#713883`](https://lwn.net/Vulnerabilities/713883/) ([search](http://search.nix.gsc.io/?q=irssi-otr&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=irssi-otr+in%3Apath&type=Code))  irssi-otr: information leak
 - [x] [`#713270`](https://lwn.net/Vulnerabilities/713270/) ([search](http://search.nix.gsc.io/?q=libgd2&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libgd2+in%3Apath&type=Code))  libgd2: two vulnerabilities
 - [x] [`#713272`](https://lwn.net/Vulnerabilities/713272/) ([search](http://search.nix.gsc.io/?q=libplist&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libplist+in%3Apath&type=Code))  libplist: two vulnerabilities
 - [x] [`#713565`](https://lwn.net/Vulnerabilities/713565/) ([search](http://search.nix.gsc.io/?q=mupdf&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=mupdf+in%3Apath&type=Code))  mupdf: three vulnerabilities
 - [x] [`#713426`](https://lwn.net/Vulnerabilities/713426/) ([search](http://search.nix.gsc.io/?q=bzrtp&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bzrtp+in%3Apath&type=Code))  bzrtp: man-in-the-middle vulnerability
 - [x] [`#713420`](https://lwn.net/Vulnerabilities/713420/) ([search](http://search.nix.gsc.io/?q=ntfs-3g&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=ntfs-3g+in%3Apath&type=Code))  ntfs-3g: privilege escalation
 - [x] [`#665254`](https://lwn.net/Vulnerabilities/665254/) ([search](http://search.nix.gsc.io/?q=openldap&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openldap+in%3Apath&type=Code))  openldap: unintended cipher usage
 - [x] [`#713274`](https://lwn.net/Vulnerabilities/713274/) ([search](http://search.nix.gsc.io/?q=openssh&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=openssh+in%3Apath&type=Code))  openssh: denial of service
 - [x] [`#713569`](https://lwn.net/Vulnerabilities/713569/) ([search](http://search.nix.gsc.io/?q=phpMyAdmin&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=phpMyAdmin+in%3Apath&type=Code))  phpmyadmin: multiple vulnerabilities
 - [x] [`#713269`](https://lwn.net/Vulnerabilities/713269/) ([search](http://search.nix.gsc.io/?q=salt&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=salt+in%3Apath&type=Code))  salt: two vulnerabilities
 - [x] [`#713771`](https://lwn.net/Vulnerabilities/713771/) ([search](http://search.nix.gsc.io/?q=spice&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=spice+in%3Apath&type=Code))  spice: two vulnerabilities
 - [x] [`#713563`](https://lwn.net/Vulnerabilities/713563/) ([search](http://search.nix.gsc.io/?q=svgsalamander&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=svgsalamander+in%3Apath&type=Code))  svgsalamander: server-side request forgery
 - [x] [`#713564`](https://lwn.net/Vulnerabilities/713564/) ([search](http://search.nix.gsc.io/?q=wavpack&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wavpack+in%3Apath&type=Code))  wavpack: multiple vulnerabilities
 - [x] [`#713772`](https://lwn.net/Vulnerabilities/713772/) ([search](http://search.nix.gsc.io/?q=gst-plugins-bad&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gst-plugins-bad+in%3Apath&type=Code))  gst-plugins-bad: two vulnerabilities
 - [x] [`#713773`](https://lwn.net/Vulnerabilities/713773/) ([search](http://search.nix.gsc.io/?q=gst-plugins-base-libs&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gst-plugins-base-libs+in%3Apath&type=Code))  gst-plugins-base-libs: multiple vulnerabilities
 - [x] [`#713774`](https://lwn.net/Vulnerabilities/713774/) ([search](http://search.nix.gsc.io/?q=gst-plugins-good&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gst-plugins-good+in%3Apath&type=Code))  gst-plugins-good: multiple vulnerabilities
 - [x] [`#713775`](https://lwn.net/Vulnerabilities/713775/) ([search](http://search.nix.gsc.io/?q=gst-plugins-ugly&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gst-plugins-ugly+in%3Apath&type=Code))  gst-plugins-ugly: two vulnerabilities
 - [x] [`#713776`](https://lwn.net/Vulnerabilities/713776/) ([search](http://search.nix.gsc.io/?q=gstreamer&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=gstreamer+in%3Apath&type=Code))  gstreamer: denial of service
 - [x] [`#713782`](https://lwn.net/Vulnerabilities/713782/) ([search](http://search.nix.gsc.io/?q=iio-sensor-proxy&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=iio-sensor-proxy+in%3Apath&type=Code))  iio-sensor-proxy: unspecified
 - [x] [`#713428`](https://lwn.net/Vulnerabilities/713428/) ([search](http://search.nix.gsc.io/?q=iucode-tool&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=iucode-tool+in%3Apath&type=Code))  iucode-tool: code execution
 - [x] [`#713423`](https://lwn.net/Vulnerabilities/713423/) ([search](http://search.nix.gsc.io/?q=jasper&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jasper+in%3Apath&type=Code))  jasper: code execution
 - [x] [`#713424`](https://lwn.net/Vulnerabilities/713424/) ([search](http://search.nix.gsc.io/?q=moodle&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=moodle+in%3Apath&type=Code))  moodle: multiple vulnerabilities
 - [x] [`#713785`](https://lwn.net/Vulnerabilities/713785/) ([search](http://search.nix.gsc.io/?q=php&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=php+in%3Apath&type=Code))  php: multiple vulnerabilities
 - [x] [`#713409`](https://lwn.net/Vulnerabilities/713409/) ([search](http://search.nix.gsc.io/?q=rabbitmq-server&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rabbitmq-server+in%3Apath&type=Code))  rabbitmq-server: denial of service
 - [x] [`#713425`](https://lwn.net/Vulnerabilities/713425/) ([search](http://search.nix.gsc.io/?q=wireshark&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wireshark+in%3Apath&type=Code))  wireshark: two denial of service flaws
 - [x] [`#713271`](https://lwn.net/Vulnerabilities/713271/) ([search](http://search.nix.gsc.io/?q=wordpress&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=wordpress+in%3Apath&type=Code))  wordpress: multiple vulnerabilities

### GraphicsMagick (2 issues)
 - [x] [`#713787`](https://lwn.net/Vulnerabilities/713787/) ([search](http://search.nix.gsc.io/?q=GraphicsMagick&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=GraphicsMagick+in%3Apath&type=Code))  GraphicsMagick: multiple vulnerabilities
 - [x] [`#713786`](https://lwn.net/Vulnerabilities/713786/) ([search](http://search.nix.gsc.io/?q=GraphicsMagick&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=GraphicsMagick+in%3Apath&type=Code))  GraphicsMagick: multiple vulnerabilities

### kernel (3 issues)
 - [x] [`#713884`](https://lwn.net/Vulnerabilities/713884/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: information leak
 - [x] [`#713881`](https://lwn.net/Vulnerabilities/713881/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: denial of service
 - [x] [`#713570`](https://lwn.net/Vulnerabilities/713570/) ([search](http://search.nix.gsc.io/?q=kernel&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=kernel+in%3Apath&type=Code))  kernel: two vulnerabilities

### libtiff (2 issues)
 - [x] [`#713880`](https://lwn.net/Vulnerabilities/713880/) ([search](http://search.nix.gsc.io/?q=libtiff&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libtiff+in%3Apath&type=Code))  tiff: can't write files
 - [x] [`#713268`](https://lwn.net/Vulnerabilities/713268/) ([search](http://search.nix.gsc.io/?q=libtiff&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libtiff+in%3Apath&type=Code))  libtiff: information leak

### rtmpdump (2 issues)
 - [x] [`#713784`](https://lwn.net/Vulnerabilities/713784/) ([search](http://search.nix.gsc.io/?q=rtmpdump&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rtmpdump+in%3Apath&type=Code))  rtmpdump: multiple vulnerabilities
 - [x] [`#670061`](https://lwn.net/Vulnerabilities/670061/) ([search](http://search.nix.gsc.io/?q=rtmpdump&i=fosho&repos=nixos-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=rtmpdump+in%3Apath&type=Code))  rtmpdump: code execution

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22549

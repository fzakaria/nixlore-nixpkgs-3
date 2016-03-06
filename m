From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Archiveopteryx has hard coded runtime directories pointing to the Nix store
Date: Sun, 06 Mar 2016 07:32:16 +0000
Message-ID: <13707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13707
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: 3.16.0-62-generic
- System: Ubuntu 14.04.4 LTS
- Nix version: 1.11.2
- Nixpkgs version: 014a30d (nixpkgs-unstable)
## Describe your issue here

While the main process `archiveopteryx` accepts a flag to use an alternate config file, the utility `aox` can only use a compile-time option CONFIGDIR.

PIDFILEDIR has a similar issue, except it can't be configured at run time at all. I recently notices that `archiveopteryx` has been writing to `/nix/store/blah-archiveopteryx-3.2.0/lib/pidfiles/`.
### Expected result

While it'll be ideal if the package can use an alternative CONFIGDIR and PIDFILEDIR, for now it's better to point them to some runtime places instead of the Nix store. I have a patch that uses /usr/local/archiveopteryx and /usr/local/archiveopteryx/lib/pidfiles respectively. These are default paths. Let me know if you think they should point elsewhere.

```
$ $(nix-build -A archiveopteryx)/bin/aox show build
Archiveopteryx version 3.2.0, http://archiveopteryx.org/3.2.0
Built on Mar 10 2014 13:59:41
Build source: oryx.git/v3.2.0
Jamsettings:
CONFIGDIR = /usr/local/archiveopteryx
PIDFILEDIR = /usr/local/archiveopteryx/lib/pidfiles
BINDIR = /nix/store/hlcaqvqnw31zwmmfdq3y8v11kd0n0vfg-archiveopteryx-3.2.0/bin
SBINDIR = /nix/store/hlcaqvqnw31zwmmfdq3y8v11kd0n0vfg-archiveopteryx-3.2.0/bin
MANDIR = /nix/store/hlcaqvqnw31zwmmfdq3y8v11kd0n0vfg-archiveopteryx-3.2.0/man
LIBDIR = /nix/store/hlcaqvqnw31zwmmfdq3y8v11kd0n0vfg-archiveopteryx-3.2.0/lib
INITDIR = /nix/store/hlcaqvqnw31zwmmfdq3y8v11kd0n0vfg-archiveopteryx-3.2.0/lib
AOXUSER = aox
AOXGROUP = aox
VERSION = 3.2.0
```
### Actual result

```
$ $(nix-build -A archiveopteryx)/bin/aox show build
Archiveopteryx version 3.2.0, http://archiveopteryx.org/3.2.0
Built on Mar 10 2014 13:59:41
Build source: oryx.git/v3.2.0
Jamsettings:
CONFIGDIR = /nix/store/92r0y3mci3cpciziwg8zhrim2587m7fp-archiveopteryx-3.2.0
PIDFILEDIR = /nix/store/92r0y3mci3cpciziwg8zhrim2587m7fp-archiveopteryx-3.2.0/lib/pidfiles
BINDIR = /nix/store/92r0y3mci3cpciziwg8zhrim2587m7fp-archiveopteryx-3.2.0/bin
SBINDIR = /nix/store/92r0y3mci3cpciziwg8zhrim2587m7fp-archiveopteryx-3.2.0/sbin
MANDIR = /nix/store/92r0y3mci3cpciziwg8zhrim2587m7fp-archiveopteryx-3.2.0/man
LIBDIR = /nix/store/92r0y3mci3cpciziwg8zhrim2587m7fp-archiveopteryx-3.2.0/lib
INITDIR = /nix/store/92r0y3mci3cpciziwg8zhrim2587m7fp-archiveopteryx-3.2.0/lib
AOXUSER = aox
AOXGROUP = aox
VERSION = 3.2.0
```
### Steps to reproduce

See above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13707

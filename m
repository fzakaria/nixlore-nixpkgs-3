From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pharo window freezes on startup
Date: Mon, 29 Oct 2018 03:06:13 +0000
Message-ID: <49375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49375
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A new (~1 week old) build of pharo-spur64 doesn't start an image. The window is blank, not responding, its CPU core is at 100% load.
Another, older build, works with the same image perfectly fine.

### Steps to reproduce
```
nix-env -i /nix/store/p76waam9pv48gw5n9s9h3sadq9q3163s-pharo-spur64 --option binary-caches https://cache.nixos.org
/nix/store/p76waam9pv48gw5n9s9h3sadq9q3163s-pharo-spur64/bin/pharo-spur64  Pharo.image
```
--> FAIL

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.03.132835.e930c685d51 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Details about the image:

`file -L -b -m /nix/store/7rncd32nzc8pxib7rycsw4xicqhk01sf-magic Pharo.image`
> Smalltalk image Spur 64b +C+NF+Tag (68021)

Details about the failing Pharo build:

`/nix/store/p76waam9pv48gw5n9s9h3sadq9q3163s-pharo-spur64/bin/pharo-spur64 --version`

> 5.0-git.6a63f68a3dd4deb7c17dd2c7ac6e4dd4b0b6d937 Thu Oct 18 10:59:56 UTC 2018 gcc 7.3.0 [Production Spur 64-bit VM]
> CoInterpreter VMMaker.oscog-eem.2231 uuid: de62947a-7f40-4977-a232-e06a3a80c939 Jan 1 1970
> StackToRegisterMappingCogit VMMaker.oscog-eem.2227 uuid: 7ea146b4-39ce-4de7-afa3-a76ed1d1da35 Jan 1 1970
> VM: git.6a63f68a3dd4deb7c17dd2c7ac6e4dd4b0b6d937 https://github.com/pharo-project/pharo-vm $ Date: Tue May 30 19:41:27 2017 -0700 $
> Plugins: $Rev$
> Linux localhost 4.9.130 #1-NixOS SMP Sat Sep 29 10:07:35 UTC 2018 x86_64 GNU/Linux
> plugin path: /nix/store/p76waam9pv48gw5n9s9h3sadq9q3163s-pharo-spur64/ [default: /nix/store/p76waam9pv48gw5n9s9h3sadq9q3163s-pharo-spur64/]

## An older Pharo build that works:
(*)` /nix/store/sgnkmhrvz3z5911hvnq4b13isfdkwyn1-pharo-spur64/bin/pharo-spur64 Pharo.image`  --> SUCCESS

as well as `/nix/store/6rnhnqxkb9a4a4vsnx8biwpbkpx89mcb-pharo/bin/pharo Pharo.image` --> SUCCESS,
which calls pharo-spur64 in line (*).
6rnhnqxkb9a4a4vsnx8biwpbkpx89mcb-pharo is an older instantiation of nixos.pharo derived locally.


`/nix/store/sgnkmhrvz3z5911hvnq4b13isfdkwyn1-pharo-spur64/bin/pharo-spur64 --version`

> 5.0-git.6a63f68a3dd4deb7c17dd2c7ac6e4dd4b0b6d937 Sun Dec 10 14:41:19 UTC 2017 gcc 4.8.5 [Production Spur 64-bit VM]
> CoInterpreter VMMaker.oscog-eem.2231 uuid: de62947a-7f40-4977-a232-e06a3a80c939 Dec 10 2017
> StackToRegisterMappingCogit VMMaker.oscog-eem.2227 uuid: 7ea146b4-39ce-4de7-afa3-a76ed1d1da35 Dec 10 2017
> VM: git.6a63f68a3dd4deb7c17dd2c7ac6e4dd4b0b6d937 https://github.com/pharo-project/pharo-vm $ Date: Tue May 30 19:41:27 2017 -0700 $
> Plugins: $Rev$
> Linux localhost 4.9.52 #1-NixOS SMP Wed Sep 27 12:40:05 UTC 2017 x86_64 GNU/Linux
> plugin path: /nix/store/sgnkmhrvz3z5911hvnq4b13isfdkwyn1-pharo-spur64/ [default: /nix/store/sgnkmhrvz3z5911hvnq4b13isfdkwyn1-pharo-spur64/]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49375

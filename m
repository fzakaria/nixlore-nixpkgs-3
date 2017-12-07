From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lisp-modules shell.nix broken?
Date: Thu, 07 Dec 2017 01:37:09 +0000
Message-ID: <32395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32395
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm unable to run `nix-shell` with the `shell.nix` found in `pkgs/development/lisp-modules/`.

Note: this seems to be a different problem from #32344, since it occurs when merely starting up the `nix-shell` in the directory, without even getting to the stage of trying to run `quicklisp-to-nix .`.

### Steps to reproduce
```
git checkout 9adbe6476107c16fb5d70430560e57a344613ae4
cd pkgs/development/lisp-modules/
nix-shell --pure
```
### Output
```
these derivations will be built:
  /nix/store/kxmk76c50cbzszrzsxwcnmbqmxk1vx9i-quicklisp-to-nix-1.0.0.drv
  /nix/store/3hakgfrl0jk0zdmcrfhl13birhylkgq1-ql-to-nix.drv
building path(s) ‘/nix/store/wpz7r5a2mqm276g5xn41rx1gqf5n183w-quicklisp-to-nix-1.0.0’
mkdir: cannot create directory '/homeless-shelter': Permission denied
unpacking sources
unpacking source archive /nix/store/ff254h7vi33fya462agcfqjqvf42cld2-quicklisp-to-nix
source root is quicklisp-to-nix
patching sources
configuring
no configure script, doing nothing
building
This is SBCL 1.4.2.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
WARNING:
   You are using ASDF version 3.3.1 (probably from (require "asdf") or loaded
   by quicklisp) and have an older version of ASDF 3.1.7 registered at
   #P"/nix/store/xynn12awf5gk9qqzcyh8s2nsqbd16jam-cl-wrapper-script/lib/common-lisp/asdf/asdf.asd".
   Having an ASDF installed and registered is the normal way of configuring
   ASDF to upgrade itself, and having an old version registered is a
   configuration error. ASDF will ignore this configured system rather than
   downgrade itself. In the future, you may want to either: (a) upgrade this
   configured ASDF to a newer version, (b) install a newer ASDF and register it
   in front of the former in your configuration, or (c) uninstall or unregister
   this and any other old version of ASDF from your configuration. Note that
   the older ASDF might be registered implicitly through configuration
   inherited from your system installation, in which case you might have to
   specify :ignore-inherited-configuration in your in your
   ~/.config/common-lisp/source-registry.conf or other source-registry
   configuration file, environment variable or lisp parameter. Indeed, a likely
   offender is an obsolete version of the cl-asdf debian or ubuntu package,
   that you might want to upgrade (if a recent enough version is available) or
   else remove altogether (since most implementations ship with a recent asdf);
   if you lack the system administration rights to upgrade or remove this
   package, then you might indeed want to either install and register a more
   recent version, or use :ignore-inherited-configuration to avoid registering
   the old one. Please consult ASDF documentation and/or experts.


debugger invoked on a ASDF/FIND-COMPONENT:MISSING-COMPONENT in thread
#<THREAD "main thread" RUNNING {1001948083}>:
  Component :MD5 not found

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [RETRY                        ] Retry ASDF operation.
  1: [CLEAR-CONFIGURATION-AND-RETRY] Retry ASDF operation after resetting the
                                     configuration.
  2:                                 Retry ASDF operation.
  3:                                 Retry ASDF operation after resetting the
                                     configuration.
  4: [CONTINUE                     ] Ignore runtime option --eval "(ql-to-nix::dump-image)".
  5: [ABORT                        ] Skip rest of --eval and --load options.
  6:                                 Skip to toplevel READ/EVAL/PRINT loop.
  7: [EXIT                         ] Exit SBCL (calling #'EXIT, killing the process).

((:METHOD ASDF/OPERATE:OPERATE (SYMBOL T)) ASDF/OPERATE:BUILD-OP :MD5) [fast-method]
   source: (ERROR 'MISSING-COMPONENT :REQUIRES COMPONENT)
0] 
* installing
cp: cannot stat 'quicklisp-to-nix': No such file or directory
builder for ‘/nix/store/kxmk76c50cbzszrzsxwcnmbqmxk1vx9i-quicklisp-to-nix-1.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/kxmk76c50cbzszrzsxwcnmbqmxk1vx9i-quicklisp-to-nix-1.0.0.drv’ failed
/home/kkini/.nix-profile/bin/nix-shell: failed to build all dependencies
```
I see three issues here:

1. The error about `/homeless-shelter` being inaccessible
2. The warning about mismatched `asdf` versions
3. The error about a missing `:md5` component (where?)

Ping @bradleyjensen, @7c6f434c.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-327.36.2.el7.x86_64, Oracle Linux Server, 7.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(kkini): `"nixpkgs-18.03pre121931.561de381bcc"`
 - nixpkgs: `/home/kkini/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32395

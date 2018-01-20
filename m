From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] firefox-bin: 57.0.4 -> 58.0, firefox-esr: 52.5.3esr -> 52.6.0esr
Date: Sat, 20 Jan 2018 09:43:43 +0000
Message-ID: <34073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34073
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Release notes are not updated yet:
https://www.mozilla.org/en-US/firefox/58.0/releasenotes/
https://www.mozilla.org/en-US/firefox/52.6.0/releasenotes/

Notes on the source package:

I could not build the source package. It results in `error: failed to acquire jobserver token`.

This may related to the following issues:

- https://github.com/NixOS/nixpkgs/issues/33050
- https://github.com/NixOS/nixpkgs/pull/33975
- https://github.com/alexcrichton/backtrace-rs/issues/78

Using rustc 1.23.0 doesn't help.

Full message:
```
[nix-shell:~/tmp/firefox-58.0]$ ./mach build
 0:00.48 /nix/store/pi3cnkd4v5d4ncgg1c4m3avmvdin953s-gnumake-4.2.1/bin/make -f client.mk -s
 0:01.50 Adding client.mk options from /home/t/tmp/firefox-58.0/mozconfig:
 0:01.50     MOZ_OBJDIR=/home/t/tmp/firefox-58.0/obj-x86_64-pc-linux-gnu
 0:01.50     OBJDIR=/home/t/tmp/firefox-58.0/obj-x86_64-pc-linux-gnu
 0:01.50     FOUND_MOZCONFIG=/home/t/tmp/firefox-58.0/mozconfig
 0:01.76 Elapsed: 0.00s; From dist/branding: Kept 4 existing; Added/updated 0; Removed 0 files and 0 directories.
 0:01.77 Elapsed: 0.00s; From dist/public: Kept 0 existing; Added/updated 0; Removed 0 files and 0 directories.
 0:01.77 Elapsed: 0.00s; From dist/xpi-stage: Kept 3 existing; Added/updated 0; Removed 0 files and 0 directories.
 0:01.78 Elapsed: 0.00s; From dist/private: Kept 0 existing; Added/updated 0; Removed 0 files and 0 directories.
 0:01.81 Elapsed: 0.03s; From _tests: Kept 453 existing; Added/updated 0; Removed 0 files and 0 directories.
 0:01.83 Elapsed: 0.06s; From dist/idl: Kept 1006 existing; Added/updated 0; Removed 0 files and 0 directories.
 0:01.94 Elapsed: 0.16s; From dist/bin: Kept 2101 existing; Added/updated 0; Removed 0 files and 0 directories.
 0:02.03 Elapsed: 0.26s; From dist/include: Kept 4908 existing; Added/updated 0; Removed 0 files and 0 directories.
 0:02.05 buildid.h
 0:02.13 source-repo.h
 0:02.24 backend.mk:2263: warning: overriding recipe for target '../dist/system_wrappers/pixman.h'
 0:02.24 backend.mk:1353: warning: ignoring old recipe for target '../dist/system_wrappers/pixman.h'
 0:02.26 backend.mk:2263: warning: overriding recipe for target '../dist/system_wrappers/pixman.h'
 0:02.26 backend.mk:1353: warning: ignoring old recipe for target '../dist/system_wrappers/pixman.h'
 0:02.27 application.ini
 0:02.37 application.ini.h
 0:02.47 Elapsed: 0.06s; From ../../dist/idl: Kept 1006 existing; Added/updated 0; Removed 0 files and 0 directories.
 0:02.67 force-cargo-library-build
 0:03.35    Compiling slab v0.3.0
 0:03.76 error: failed to acquire jobserver token
 0:03.76 
 0:03.76 Caused by:
 0:03.76   Resource temporarily unavailable (os error 11)
 0:03.76 make[4]: *** [/home/t/tmp/firefox-58.0/config/rules.mk:953: force-cargo-library-build] Error 101
 0:03.76 make[3]: *** [/home/t/tmp/firefox-58.0/config/recurse.mk:73: toolkit/library/rust/target] Error 2
 0:03.76 make[3]: *** Waiting for unfinished jobs....
 0:03.93 libnetwerk_dns_mdns_libmdns.a.desc
 0:04.32 libnetwerk_streamconv.a.desc
 0:04.42 libnetwerk_mime.a.desc
 0:04.70 libnetwerk_socket.a.desc
 0:07.56 libnetwerk_streamconv_converters.a.desc
 0:09.15 libnetwerk_cache.a.desc
 0:13.51 libnetwerk_cache2.a.desc
 0:13.58 make[2]: *** [/home/t/tmp/firefox-58.0/config/recurse.mk:33: compile] Error 2
 0:13.58 make[1]: *** [/home/t/tmp/firefox-58.0/config/rules.mk:432: default] Error 2
 0:13.58 make: *** [client.mk:274: build] Error 2
 0:13.60 0 compiler warnings present.
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34073
base-commit: 6428287fcbeb0bde1389ea3f7710946ac1dc9272

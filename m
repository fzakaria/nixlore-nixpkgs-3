From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] android-file-transfer: get working for darwin
Date: Thu, 22 Aug 2019 21:11:08 +0000
Message-ID: <67301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67301
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

- For tracking, this build runs into the cmake problem (not detecting features for "clang")
 when building on Darwin #54606

Unfortunately this is a work-in-progress: the files under `bin` seem to work fine, but the qt `Application` doesn't open yet:
```bash
$ open result/Applications/android-file-transfer.app
LSOpenURLsWithRole() failed with error -10810 for the file result/Applications/android-file-transfer.app.

$ ./result/Applications/android-file-transfer.app/Contents/MacOS/android-file-transfer
objc[32001]: Class QMacAutoReleasePoolTracker is implemented in both /nix/store/frk8i1qi24vx554fq0iiwd9p93dl0jdf-qtbase-5.12.0/lib/libQt5Core.5.dylib (0x103ec9768) and /nix/store/l08dykbz30jph236w6qqn0hgs9916kh6-qtbase-5.11.3/lib/libQt5Core.5.dylib (0x109ba6708). One of the two will be used. Which one is undefined.
objc[32001]: Class QT_ROOT_LEVEL_POOL__THESE_OBJECTS_WILL_BE_RELEASED_WHEN_QAPP_GOES_OUT_OF_SCOPE is implemented in both /nix/store/frk8i1qi24vx554fq0iiwd9p93dl0jdf-qtbase-5.12.0/lib/libQt5Core.5.dylib (0x103ec97e0) and /nix/store/l08dykbz30jph236w6qqn0hgs9916kh6-qtbase-5.11.3/lib/libQt5Core.5.dylib (0x109ba6780). One of the two will be used. Which one is undefined.
objc[32001]: Class RunLoopModeTracker is implemented in both /nix/store/frk8i1qi24vx554fq0iiwd9p93dl0jdf-qtbase-5.12.0/lib/libQt5Core.5.dylib (0x103ec9808) and /nix/store/l08dykbz30jph236w6qqn0hgs9916kh6-qtbase-5.11.3/lib/libQt5Core.5.dylib (0x109ba67a8). One of the two will be used. Which one is undefined.
QObject::moveToThread: Current thread (0x7fef5c7002a0) is not the object's thread (0x7fef5c41d180).
Cannot move to target thread (0x7fef5c7002a0)

You might be loading two sets of Qt binaries into the same process. Check that all plugins are compiled against the right Qt binaries. Export DYLD_PRINT_LIBRARIES=1 and check that only one set of binaries are being loaded.
qt.qpa.plugin: Could not load the Qt platform plugin "cocoa" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: cocoa, minimal, offscreen.

[1]    32001 abort 
```
Not sure how to properly add the cocoa lib that qt needs? I tried adding `qtmacextras` to build inputs but that didn't work either.

When complete, will close #60495

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67301
base-commit: dfc6d580bcc76f92a7ef2ab502a18ea4251594c2

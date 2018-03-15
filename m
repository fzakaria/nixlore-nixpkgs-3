From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] webkitgtk: 2.18 -> 2.20
Date: Thu, 15 Mar 2018 01:21:21 +0000
Message-ID: <37050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37050
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://webkitgtk.org/2018/03/12/webkitgtk2.20.0-released.html
cc @hamishmack @groxxda

###### Things done

### Update: as of second patch, build on nixos succeeds

~The build fails with~
```
...
[ 79%] Generating ../../DerivedSources/WebKit/WebInspectorUIMessageReceiver.cpp, ../../DerivedSources/WebKit/WebInspectorUIMessages.h
[ 79%] Generating ../../DerivedSources/WebKit/LegacyCustomProtocolManagerMessageReceiver.cpp, ../../DerivedSources/WebKit/LegacyCustomProtocolManagerMessages.h
[ 79%] Generating ../../DerivedSources/WebKit/StorageAreaMapMessageReceiver.cpp, ../../DerivedSources/WebKit/StorageAreaMapMessages.h
[ 79%] Generating ../../DerivedSources/WebKit/LegacyCustomProtocolManagerProxyMessageReceiver.cpp, ../../DerivedSources/WebKit/LegacyCustomProtocolManagerProxyMessages.h
[ 79%] Generating ../../inspector-resources.stamp
No such file or directory
make[2]: *** [Source/WebKit/CMakeFiles/WebKit.dir/build.make:2191: inspector-resources.stamp] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:1239: Source/WebKit/CMakeFiles/WebKit.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 79%] Linking CXX static library ../../lib/libWebCoreTestSupport.a
[ 79%] Built target WebCoreTestSupport
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/0303qc28jl5h5bv9rbxjhp4ir54bvil3-webkitgtk-2.20.0.drv' failed with exit code 2
error: build of '/nix/store/0303qc28jl5h5bv9rbxjhp4ir54bvil3-webkitgtk-2.20.0.drv' failed: builder for '/nix/store/0303qc28jl5h5bv9rbxjhp4ir54bvil3-webkitgtk-2.20.0.drv' failed with exit code 2
error: build of '/nix/store/0303qc28jl5h5bv9rbxjhp4ir54bvil3-webkitgtk-2.20.0.drv' failed
```

### Darwin support:

None of the Darwin patches apply any more, and since I don't own a Mac
to test new ones, I deleted them from the build. Please re-add as
necessary.
The patch expression also likely needs updating.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37050
base-commit: 92a77abd31e6c252390b1baa8a25553909e3f344

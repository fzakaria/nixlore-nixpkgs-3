From: "jiridanek" <jiridanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMake is unable to `find_package(Ruby)` because of unusual `with-soname` in ruby package
Date: Sat, 11 Apr 2020 15:22:03 +0000
Message-ID: <85001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85001
X-GitHub-Login: jiridanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CMake has certain expectations when running `FindRuby.cmake`. The ruby nixpkg does not meet those. The problem is that the `.so` file is named `libruby_v2_6_5.so` instead of `libruby-2.6.5.so`, which is one of the values in `_RUBY_POSSIBLE_LIB_NAMES` as shown below (one of values in `_RUBY_POSSIBLE_LIB_NAMES` CMake variable).

**To Reproduce**

```cmake
set(_RUBY_DEBUG_OUTPUT TRUE)
find_package(Ruby)
```

This prints

```
-- --------FindRuby.cmake debug------------
-- _RUBY_POSSIBLE_EXECUTABLE_NAMES: ruby;ruby2.4;ruby24;ruby2.3;ruby23;ruby2.2;ruby22;ruby2.1;ruby21;ruby2.0;ruby20;ruby1.9;ruby19;ruby1.8;ruby18
-- _RUBY_POSSIBLE_LIB_NAMES: ruby;ruby-static;ruby2.6;ruby26;ruby-2.6;ruby-2.6.5
-- RUBY_ARCH_DIR: /nix/store/idjl5n00a8wr16zhwn3mrk1f3qr4bxkx-ruby-2.6.5/lib/ruby/2.6.0/x86_64-linux
-- RUBY_HDR_DIR: /nix/store/idjl5n00a8wr16zhwn3mrk1f3qr4bxkx-ruby-2.6.5/include/ruby-2.6.0
-- RUBY_POSSIBLE_LIB_DIR: /nix/store/idjl5n00a8wr16zhwn3mrk1f3qr4bxkx-ruby-2.6.5/lib
-- Found RUBY_VERSION: "2.6.5" , short: "2.6", nodot: "26"
-- _RUBY_REQUIRED_VARS: RUBY_EXECUTABLE;RUBY_INCLUDE_DIR;RUBY_LIBRARY;RUBY_CONFIG_INCLUDE_DIR
-- RUBY_EXECUTABLE: /nix/store/idjl5n00a8wr16zhwn3mrk1f3qr4bxkx-ruby-2.6.5/bin/ruby
-- RUBY_LIBRARY: RUBY_LIBRARY-NOTFOUND
-- RUBY_INCLUDE_DIR: /nix/store/idjl5n00a8wr16zhwn3mrk1f3qr4bxkx-ruby-2.6.5/include/ruby-2.6.0
-- RUBY_CONFIG_INCLUDE_DIR: /nix/store/idjl5n00a8wr16zhwn3mrk1f3qr4bxkx-ruby-2.6.5/include/ruby-2.6.0/x86_64-linux
-- --------------------
-- Could NOT find Ruby (missing: RUBY_LIBRARY) (found version "2.6.5")
```

```bash
$ ls /nix/store/idjl5n00a8wr16zhwn3mrk1f3qr4bxkx-ruby-2.6.5/liblibruby_v2_6_5.so
libruby_v2_6_5.so.2.6  libruby_v2_6_5.so.2.6.5  pkgconfig  ruby
```

For example, `FindPython` works fine. The libraries there are

```
$ ls /nix/store/n8nviwmllwqv0fjsar8v8k8gjap1vhcw-python3-3.7.6/lib/
libpython3.7m.so  libpython3.7m.so.1.0  libpython3.so  pkgconfig  python3.7
```

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.22, NixOS, 20.03beta321.be346a1f4bd (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta321.be346a1f4bd, nixos-hardware"`
 - channels(jdanek): `"nixos-unstable-20.09pre218613.ae6bdcc5358"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85001

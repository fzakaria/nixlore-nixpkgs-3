From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: 1.26.2 -> 2.0.2
Date: Thu, 24 Dec 2026 17:11:47 +0000
Message-ID: <605989.c8040632130@nixpkgs.nixlore.dev>
In-Reply-To: <605989@nixpkgs.nixlore.dev>
References: <605989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605989#issuecomment-8040632130
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224171147.auqHL_XoathVlEOzR7fGLaTdHFb_5MyXEWmGcfcmu6k@z>

Fails to build on darwin

```
make: Entering directory '/nix/var/nix/b/04lr3jdiwnhajfwxwdidi9gcyy/source/app/node_modules/better-sqlite3/build'
  TOUCH 4292fa9a667d77b27488aa109b010a85bce8e4e7a1c7aa0370cea902395c3866.intermediate
  ACTION deps_sqlite3_gyp_locate_sqlite3_target_copy_builtin_sqlite3 4292fa9a667d77b27488aa109b010a85bce8e4e7a1c7aa0370cea902395c3866.intermediate
  TOUCH Release/obj.target/deps/locate_sqlite3.stamp
  CC(target) Release/obj.target/sqlite3/gen/sqlite3/sqlite3.o
  LIBTOOL-STATIC Release/sqlite3.a
  CXX(target) Release/obj.target/better_sqlite3/src/better_sqlite3.o
In file included from ../src/better_sqlite3.cpp:1:
In file included from /nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/cassert:22:
In file included from /nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/__config:15:
/nix/store/ar0ac2cmr4h111880nynmgm8dm1rl21p-libcxx-22.1.6+apple-sdk-27.0/include/c++/v1/__configuration/availability.h:204:4: warning: "The selected platform is no longer supported by libc++." [-W#warnings]
  204 | #  warning "The selected platform is no longer supported by libc++."
      |    ^
1 warning generated.
  SOLINK_MODULE(target) Release/better_sqlite3.node
ld: warning: dylib (/nix/store/947siplrqg26jmg0zbhi8ihm3k1ay5qm-gettext-1.0/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (11.0)
  CC(target) Release/obj.target/test_extension/deps/test_extension.o
  SOLINK_MODULE(target) Release/test_extension.node
ld: warning: dylib (/nix/store/947siplrqg26jmg0zbhi8ihm3k1ay5qm-gettext-1.0/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (11.0)
rm 4292fa9a667d77b27488aa109b010a85bce8e4e7a1c7aa0370cea902395c3866.intermediate
make: Leaving directory '/nix/var/nix/b/04lr3jdiwnhajfwxwdidi9gcyy/source/app/node_modules/better-sqlite3/build'
gyp info ok
~/source
no configure script, doing nothing
configurePhase completed in 36 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing npmBuildHook
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "platform". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "target". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config "arch". This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.

> mailspring-root@0.0.1 build
> node app/build/build.js

---> Building mailspring-fm
Error: spawn swift ENOENT
    at ChildProcess._handle.onexit (node:internal/child_process:316:19)
    at onErrorNT (node:internal/child_process:554:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
  errno: -2,
  code: 'ENOENT',
  syscall: 'spawn swift',
  path: 'swift',
  spawnargs: [
    'build',
    '-c',
    'release',
    '--arch',
    'arm64',
    '--package-path',
    '/nix/var/nix/b/04lr3jdiwnhajfwxwdidi9gcyy/source/app/native/mailspring-fm'
  ]
}

ERROR: `npm run build [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
```

Bump the release to [2.0.3](https://github.com/Foundry376/Mailspring/releases/tag/2.0.3) as well

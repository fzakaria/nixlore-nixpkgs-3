From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages.elm-test: No such file or directory
Date: Fri, 17 Aug 2018 21:37:47 +0000
Message-ID: <45280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45280
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The elm-test package in nodePackages

### Steps to reproduce

Via nixpkgs:
```
$ nix run nixpkgs.elmPackages.elm nixpkgs.nodePackages.elm-test
$ elm-test init
$ elm-test
Success! Compiled 54 modules.                                       
Successfully generated /dev/null
Unhandled exception while running the tests: { Error: spawn /nix/store/rll733jmgykq2sxrjbjgsm8hy6wzpsv8-node-elm-test-0.18.12/lib/node_modules/elm-test/bin/elm-interface-to-json ENOENT
    at exports._errnoException (util.js:1020:11)
    at Process.ChildProcess._handle.onexit (internal/child_process.js:197:32)
    at onErrorNT (internal/child_process.js:376:16)
    at _combinedTickCallback (internal/process/next_tick.js:80:11)
    at process._tickCallback (internal/process/next_tick.js:104:9)
  code: 'ENOENT',
  errno: 'ENOENT',
  syscall: 'spawn /nix/store/rll733jmgykq2sxrjbjgsm8hy6wzpsv8-node-elm-test-0.18.12/lib/node_modules/elm-test/bin/elm-interface-to-json',
  path: '/nix/store/rll733jmgykq2sxrjbjgsm8hy6wzpsv8-node-elm-test-0.18.12/lib/node_modules/elm-test/bin/elm-interface-to-json',
  spawnargs: [ '--path', '/home/example/empty/tests' ] }
```

Similar results follow from npm install. 


## Technical details

The elm-interface-to-json binary installed via npm does not work with NixOS.
After installing via `npm install`, similar issues arise. The issue was fixed for me by deleting the elm-interface-to-json binary in node_modules/elm-test/bin, and instead linking the copy from the nix store (from elmPackages).

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.56, NixOS, 18.03.132915.d6c6c7fcec6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132915.d6c6c7fcec6"`
 - channels(jason): `"bleeding-edge, temp-pijul-0.10, unstable-18.09pre147850.2428f5dda13"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

## Proposed fix

Move elm-test into elmPackages, build it against existing elm-interface-to-json.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45280

From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime.denshi: init at 3.10.5
Date: Fri, 27 Feb 2026 06:27:39 +0000
Message-ID: <494341.c3971070171@nixpkgs.nixlore.dev>
In-Reply-To: <494341@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341#issuecomment-3971070171
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260227062739.IKvfPoNWWO5gDksSD5TxBiFpBVWzE7XexKK9AJJKTJ0@z>

**Updated**: I can reproduce the error on my local aarch64-darwin (sandbox=true)

log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/skhwv8yhn9nza72ardxg2xr0qdwifdr3-source
source root is source/seanime-denshi
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/3np18cvl868n2kh2m8c8d1rz2gd8gjpf-fix-paths.patch
patching file src/main.js
Executing npmConfigHook
Configuring npm
Validating consistency between /nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/package-lock.json and /nix/store/c07vcq5np9ajpgr0zx6hndj45rl4qsf0-seanime-denshi-3.5.0-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/c07vcq5np9ajpgr0zx6hndj45rl4qsf0-seanime-denshi-3.5.0-npm-deps
Installing dependencies
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
npm warn Unknown env config "platform". This will stop working in the next major version of npm.
npm warn Unknown env config "arch". This will stop working in the next major version of npm.
npm warn deprecated inflight@1.0.6: This module is not supported, and leaks memory. Do not use it. Check out lru-cache if you want a good and tested way to coalesce async requests by a key value, which is much more comprehensive and powerful.
npm warn deprecated @npmcli/move-file@2.0.1: This functionality has been moved to @npmcli/fs
npm warn deprecated npmlog@6.0.2: This package is no longer supported.
npm warn deprecated lodash.isequal@4.5.0: This package is deprecated. Use require('node:util').isDeepStrictEqual instead.
npm warn deprecated rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported
npm warn deprecated glob@7.2.3: Old versions of glob are not supported, and contain widely publicized security vulnerabilities, which have been fixed in the current version. Please update. Support for old versions may be purchased (at exorbitant rates) by contacting i@izs.me
npm warn deprecated glob@8.1.0: Old versions of glob are not supported, and contain widely publicized security vulnerabilities, which have been fixed in the current version. Please update. Support for old versions may be purchased (at exorbitant rates) by contacting i@izs.me
npm warn deprecated are-we-there-yet@3.0.1: This package is no longer supported.
npm warn deprecated boolean@3.2.0: Package no longer supported. Contact Support at https://www.npmjs.com/support for more info.
npm warn deprecated gauge@4.0.4: This package is no longer supported.
npm warn deprecated tar@6.2.1: Old versions of tar are not supported, and contain widely publicized security vulnerabilities, which have been fixed in the current version. Please update. Support for old versions may be purchased (at exorbitant rates) by contacting i@izs.me
npm warn deprecated glob@10.5.0: Old versions of glob are not supported, and contain widely publicized security vulnerabilities, which have been fixed in the current version. Please update. Support for old versions may be purchased (at exorbitant rates) by contacting i@izs.me

added 431 packages, and audited 432 packages in 2s

64 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
patching script interpreter paths in node_modules
node_modules/dmg-license/bin/dmg-license.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/electron-updater/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/app-builder-lib/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/global-agent/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/node-api-version/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/crc-32/bin/crc32.njs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/bash"
node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/read-binary-file-arch/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/@npmcli/fs/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/node-abi/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/simple-update-notifier/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/node-gyp/update-gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/node-gyp/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/node-gyp/gyp/gyp_main.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/tools/pretty_sln.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/tools/pretty_vcproj.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/tools/graphviz.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/tools/emacs/run-unit-tests.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/sh"
node_modules/node-gyp/gyp/tools/pretty_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/common_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/win_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/input_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/__init__.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/flock_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/generator/msvs_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/MSVSSettings_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/pylib/gyp/easy_xml_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/test_gyp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3"
node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/3zrx6av2d1141igkcn8477cvbfqpcmcf-bash-5.3p9/bin/sh"
node_modules/cross-env/src/bin/cross-env-shell.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/cross-env/src/bin/cross-env.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/config-file-ts/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/@electron/rebuild/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/cx0jd5mwhn7ihryyv0qp9d33f8s1iwb7-nodejs-24.13.0/bin/node"
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
npm warn Unknown env config "platform". This will stop working in the next major version of npm.
npm warn Unknown env config "arch". This will stop working in the next major version of npm.
rebuilt dependencies successfully
patching script interpreter paths in node_modules
Finished npmConfigHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
npm warn Unknown env config "platform". This will stop working in the next major version of npm.
npm warn Unknown env config "arch". This will stop working in the next major version of npm.
  • electron-builder  version=25.1.8 os=25.2.0
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.8.4 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=38.8.4 appOutDir=dist/mac-arm64
  • copying Electron  source=/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/electron-dist/Electron.app destination=/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/dist/mac-arm64/Electron.app
  • file source doesn't exist  from=/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/binaries
  ⨯ spawn EPERM     failedTask=build stackTrace=Error: spawn EPERM
    at ChildProcess.spawn (node:internal/child_process:421:11)
    at spawn (node:child_process:796:9)
    at execFile (node:child_process:349:17)
    at /nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/builder-util/src/util.ts:99:13
    at new Promise (<anonymous>)
    at exec (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/builder-util/src/util.ts:98:10)
    at getValidIdentities (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:241:11)
    at _findIdentity (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:276:23)
    at findIdentity (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:339:12)
    at MacPackager.sign (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:246:36)
    at /nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:498:11
From previous event:
    at processImmediate (node:internal/timers:504:21)
From previous event:
    at readDirectoryAndSign (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:496:29)
    at MacPackager.signApp (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:506:11)
    at MacPackager.doSignAfterPack (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/platformPackager.ts:346:21)
    at MacPackager.doPack (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/platformPackager.ts:331:7)
    at MacPackager.pack (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:215:9)
    at Packager.doBuild (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/packager.ts:459:9)
    at executeFinally (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/builder-util/src/promise.ts:12:14)
    at Packager.build (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/app-builder-lib/src/packager.ts:393:31)
    at executeFinally (/nix/var/nix/builds/nix-45295-1141879603/source/seanime-denshi/node_modules/builder-util/src/promise.ts:12:14)
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494341 --package seanime.passthru.denshi`
Commit: [`08c6eb0f281e6ddbbebbffe41aa90da825b47f46`](https://github.com/NixOS/nixpkgs/commit/08c6eb0f281e6ddbbebbffe41aa90da825b47f46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08c6eb0f281e6ddbbebbffe41aa90da825b47f46..pull/494341/head))
Merge: [`d3b4561c65448d9d552791c4a7ceec98d26f135e`](https://github.com/NixOS/nixpkgs/commit/d3b4561c65448d9d552791c4a7ceec98d26f135e)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/22475118289

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- seanime.passthru.denshi

---
### `aarch64-linux`

  :x: 1 package failed to build:

- seanime.passthru.denshi

---

Error logs: `aarch64-linux`

seanime.passthru.denshi
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
  • electron-builder  version=25.1.8 os=6.14.0-1017-azure
  • loaded configuration  file=package.json (&quot;build&quot; field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.8.4 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=linux arch=arm64 electron=38.8.4 appOutDir=dist/linux-arm64-unpacked
  • copying Electron  source=/build/source/seanime-denshi/electron-dist destination=/build/source/seanime-denshi/dist/linux-arm64-unpacked
  • file source doesn&#x27;t exist  from=/build/source/seanime-denshi/binaries
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;dist/linux-unpacked/locales&#x27;: No such file or directory
cp: cannot stat &#x27;dist/linux-unpacked/resources&#x27;: No such file or directory
cp: cannot stat &#x27;dist/linux-unpacked/resources.pak&#x27;: No such file or directory</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- seanime.passthru.denshi

---

Error logs: `x86_64-darwin`

seanime.passthru.denshi
<pre>    at /nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/builder-util/src/util.ts:99:13
    at new Promise (&lt;anonymous&gt;)
    at exec (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/builder-util/src/util.ts:98:10)
    at getValidIdentities (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:241:11)
    at _findIdentity (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:276:23)
    at findIdentity (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:339:12)
    at MacPackager.sign (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:246:36)
    at /nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:498:11
From previous event:
    at processImmediate (node:internal/timers:504:21)
From previous event:
    at readDirectoryAndSign (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:496:29)
    at MacPackager.signApp (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:506:11)
    at MacPackager.doSignAfterPack (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/platformPackager.ts:346:21)
    at MacPackager.doPack (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/platformPackager.ts:331:7)
    at MacPackager.pack (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:215:9)
    at Packager.doBuild (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/packager.ts:459:9)
    at executeFinally (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/builder-util/src/promise.ts:12:14)
    at Packager.build (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/app-builder-lib/src/packager.ts:393:31)
    at executeFinally (/nix/build/nix-43588-1588802910/source/seanime-denshi/node_modules/builder-util/src/promise.ts:12:14)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- seanime.passthru.denshi

---

Error logs: `aarch64-darwin`

seanime.passthru.denshi
<pre>    at /nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/builder-util/src/util.ts:99:13
    at new Promise (&lt;anonymous&gt;)
    at exec (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/builder-util/src/util.ts:98:10)
    at getValidIdentities (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:241:11)
    at _findIdentity (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:276:23)
    at findIdentity (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:339:12)
    at MacPackager.sign (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:246:36)
    at /nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:498:11
From previous event:
    at processImmediate (node:internal/timers:504:21)
From previous event:
    at readDirectoryAndSign (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:496:29)
    at MacPackager.signApp (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:506:11)
    at MacPackager.doSignAfterPack (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/platformPackager.ts:346:21)
    at MacPackager.doPack (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/platformPackager.ts:331:7)
    at MacPackager.pack (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/macPackager.ts:215:9)
    at Packager.doBuild (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/packager.ts:459:9)
    at executeFinally (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/builder-util/src/promise.ts:12:14)
    at Packager.build (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/app-builder-lib/src/packager.ts:393:31)
    at executeFinally (/nix/build/nix-9123-3623495672/source/seanime-denshi/node_modules/builder-util/src/promise.ts:12:14)</pre>

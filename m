From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: Refactor `lib` and expression for related packages
Date: Mon, 20 Apr 2020 20:18:48 +0000
Message-ID: <85324.c616785735@nixpkgs.nixlore.dev>
In-Reply-To: <85324@nixpkgs.nixlore.dev>
References: <85324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85324#issuecomment-616785735
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record failure on darwin seems to be related to gyp.

OfBorg log:
```
> node-gyp rebuild
Traceback (most recent call last):
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/gyp_main.py", line 50, in <module>
    sys.exit(gyp.script_main())
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 554, in script_main
    return main(sys.argv[1:])
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 547, in main
    return gyp_main(args)
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/__init__.py", line 532, in gyp_main
    generator.GenerateOutput(flat_list, targets, data, params)
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py", line 2215, in GenerateOutput
    part_of_all=qualified_target in needed_targets)
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py", line 845, in Write
    mac_bundle_deps, extra_outputs, part_of_all)
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/generator/make.py", line 1484, in WriteTarget
    lambda p: Sourceify(self.Absolutify(p)))
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 821, in GetLdflags
    archs = self.GetActiveArchs(self.configname)
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 427, in GetActiveArchs
    xcode_archs_default = GetXcodeArchsDefault()
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 122, in GetXcodeArchsDefault
    xcode_version, _ = XcodeVersion()
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 1274, in XcodeVersion
    version_list = GetStdoutQuiet(['xcodebuild', '-version']).splitlines()
  File "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/gyp/pylib/gyp/xcode_emulation.py", line 1323, in GetStdoutQuiet
    job = subprocess.Popen(cmdlist, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
  File "/nix/store/17i7namf6rlb4vqbrsl156y53mcq0g69-python-2.7.17/lib/python2.7/subprocess.py", line 394, in __init__
    errread, errwrite)
  File "/nix/store/17i7namf6rlb4vqbrsl156y53mcq0g69-python-2.7.17/lib/python2.7/subprocess.py", line 1047, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory
gyp ERR! configure error
gyp ERR! stack Error: `gyp` failed with exit code: 1
gyp ERR! stack     at ChildProcess.onCpExit (/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/lib/configure.js:351:16)
gyp ERR! stack     at ChildProcess.emit (events.js:198:13)
gyp ERR! stack     at Process.ChildProcess._handle.onexit (internal/child_process.js:248:12)
gyp ERR! System Darwin 16.7.0
gyp ERR! command "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/bin/node" "/nix/store/pqvaqbkn0y1idnaycwdqv2924b1k05ap-nodejs-10.20.1/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
gyp ERR! cwd /nix/store/4qjghk1nj093lh6lkgml6la4lv96ahba-node_create-elm-app-4.2.4/lib/node_modules/create-elm-app/node_modules/watchpack/node_modules/fsevents
gyp ERR! node -v v10.20.1
gyp ERR! node-gyp -v v5.1.0
gyp ERR! not ok
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! fsevents@1.2.12 install: `node-gyp rebuild`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the fsevents@1.2.12 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
npm ERR! A complete log of this run can be found in:
npm ERR!     /private/tmp/nix-build-node_create-elm-app-4.2.4.drv-0/.npm/_logs/2020-04-16T09_10_28_402Z-debug.log
```
Which might be related to https://github.com/NixOS/nixpkgs/issues/84797

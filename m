From: "juk0de" <juk0de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: fails to launch (javascript error)
Date: Wed, 16 Dec 2026 17:27:45 +0000
Message-ID: <603287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603287
X-GitHub-Login: juk0de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216172745.hgJezolGYc_9ML6Dq2b4MxsTQ5mx57axKH1dO9EPYiI@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Launching discord fails with a Javascript error. Worked a few days ago.

### Steps to reproduce

Upgrade to latest stable. Launch Discord.

### Minimal reproducer
```nix

```
### Expected behaviour

Discord should launch successfully.

### Screenshots

https://github.com/user-attachments/assets/4acf57c9-6432-456f-b3ac-40ee06878813

### Relevant log output
```console
[Nix] Disabling updates already done
Discord 1.0.171
App ready
(node:358127) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `Discord --trace-deprecation ...` to show where the warning was created)
Starting app.
Starting updater.
splashScreen.initSplash(false)
splashScreen.launchMainWindow: false
fatal: Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js
Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js
    at node:internal/modules/cjs/loader:1571:15
    at Module._resolveFilename (node:electron/js2c/browser_init:1:143908)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1125:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1149:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1176:12)
    at Module._load (node:internal/modules/cjs/loader:1348:5)
    at wrapModuleLoad (node:internal/modules/cjs/loader:268:19)
    at Module.require (node:internal/modules/cjs/loader:1681:12)
    at EventEmitter.<anonymous> (/nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js:10:14604)
    at EventEmitter.wrapper (node:events:639:12)
WARNING: radv is not a conformant Vulkan implementation, testing use only.
blackbox: 12/16/2026, 6:22:21 PM GMT+1 0

----------------------------------------------
blackbox: 12/16/2026, 6:28:11 PM GMT+1 1 Sentry report: {"contexts":{"trace":{"trace_id":"eefce3e77a62454680bbaa07f75f6a9d","span_id":"b28389e560ca8c8b"},"app":{"app_start_time":"2026-12-16T17:28:11.651Z","app_memory":209252352,"free_memory":27678109696,"app_name":"discord","app_version":"1.0.171","app_arch":"x64"},"browser":{"name":"Chrome"},"chrome":{"name":"Chrome","type":"runtime","version":"152.0.7977.169"},"device":{"boot_time":"2026-12-16T15:22:40.785Z","arch":"x64","memory_size":33495195648,"free_memory":27678109696,"processor_count":12,"cpu_description":"11th Gen Intel(R) Core(TM) i5-11600 @ 2.80GHz","processor_frequency":4800,"family":"Desktop","screen_density":1,"screen_resolution":"2560x1440"},"node":{"name":"Node","type":"runtime","version":"24.22.3"},"runtime":{"name":"Electron","version":"44.11.4"},"gpu":{"name":"GPU","active":true,"id":"0x7550","vendor_id":"0x1002"},"os":{"kernel_version":"7.3.8","name":"Linux"},"culture":{"locale":"de-DE","timezone":"Europe/Berlin"},"cloud_resource":{}},"environment":"stable","release":"discord-desktop-dcbb79e1f531effaec169ad1d77c64e93126ac26","tags":{"event.origin":"electron","event.environment":"javascript","event.process":"browser"},"exception":{"values":[{"type":"Error","value":"Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js","stacktrace":{"frames":[{"filename":"node:events","module":"node:events","function":"EventEmitter.wrapper","lineno":639,"colno":12,"in_app":false},{"filename":"app:///bundle.js","module":"bundle","function":"EventEmitter.?","lineno":10,"colno":14604,"in_app":true},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"Module.require","lineno":1681,"colno":12,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"wrapModuleLoad","lineno":268,"colno":19,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"Module._load","lineno":1348,"colno":5,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"resolveForCJSWithHooks","lineno":1176,"colno":12,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"defaultResolveImplForCJSLoading","lineno":1149,"colno":10,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"wrapResolveFilename","lineno":1125,"colno":27,"in_app":false},{"filename":"node:electron/js2c/browser_init","module":"browser_init","function":"Module._resolveFilename","lineno":1,"colno":143908,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"?","lineno":1571,"colno":15,"in_app":false}]},"mechanism":{"type":"generic","handled":true}}]},"event_id":"9edd05111f6141728f4a6900c882eb6a","level":"error","platform":"node","timestamp":1797442091.866,"dist":"stable-linux-x64","sdk":{"integrations":["SentryMinidump","ElectronBreadcrumbs","ElectronNet","ElectronContext","ChildProcess","OnUncaughtException","PreloadInjection","AdditionalContext","Screenshots","GpuContext","RendererEventLoopBlock","EventFilters","FunctionToString","LinkedErrors","Console","NodeFetch","OnUnhandledRejection","ContextLines","LocalVariablesAsync","Context","NormalizePaths"]},"breadcrumbs":[{"timestamp":1797442091.761,"category":"console","data":{"arguments":["Discord 1.0.171"],"logger":"console"},"level":"log","message":"Discord 1.0.171"},{"timestamp":1797442091.813,"category":"electron","message":"app.will-finish-launching","type":"ui"},{"timestamp":1797442091.814,"category":"electron","message":"app.ready","type":"ui"},{"timestamp":1797442091.814,"category":"console","data":{"arguments":["App ready"],"logger":"console"},"level":"log","message":"App ready"},{"timestamp":1797442091.839,"category":"electron","message":"app.session-created","type":"ui"},{"timestamp":1797442091.842,"category":"console","data":{"arguments":["(node:359553) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.\n(Use `Discord --trace-deprecation ...` to show where the warning was created)"],"logger":"console"},"level":"error","message":"(node:359553) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.\n(Use `Discord --trace-deprecation ...` to show where the warning was created)"},{"timestamp":1797442091.842,"category":"console","data":{"arguments":["Starting app."],"logger":"console"},"level":"log","message":"Starting app."},{"timestamp":1797442091.843,"category":"console","data":{"arguments":["Starting updater."],"logger":"console"},"level":"log","message":"Starting updater."},{"timestamp":1797442091.845,"category":"console","data":{"arguments":["splashScreen.initSplash(false)"],"logger":"console"},"level":"log","message":"splashScreen.initSplash(false)"},{"timestamp":1797442091.845,"category":"console","data":{"arguments":["splashScreen.launchMainWindow: false"],"logger":"console"},"level":"log","message":"splashScreen.launchMainWindow: false"},{"timestamp":1797442091.846,"category":"console","data":{"arguments":["fatal: Error: Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js\nError: Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js\n    at node:internal/modules/cjs/loader:1571:15\n    at Module._resolveFilename (node:electron/js2c/browser_init:1:143908)\n    at wrapResolveFilename (node:internal/modules/cjs/loader:1125:27)\n    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1149:10)\n    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1176:12)\n    at Module._load (node:internal/modules/cjs/loader:1348:5)\n    at wrapModuleLoad (node:internal/modules/cjs/loader:268:19)\n    at Module.require (node:internal/modules/cjs/loader:1681:12)\n    at EventEmitter.<anonymous> (/nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js:10:14604)\n    at EventEmitter.wrapper (node:events:639:12)"],"logger":"console"},"level":"error","message":"fatal: Error: Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js\nError: Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js\n    at node:internal/modules/cjs/loader:1571:15\n    at Module._resolveFilename (node:electron/js2c/browser_init:1:143908)\n    at wrapResolveFilename (node:internal/modules/cjs/loader:1125:27)\n    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1149:10)\n    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1176:12)\n    at Module._load (node:internal/modules/cjs/loader:1348:5)\n    at wrapModuleLoad (node:internal/modules/cjs/loader:268:19)\n    at Module.require (node:internal/modules/cjs/loader:1681:12)\n    at EventEmitter.<anonymous> (/nix/store/baivf1spmvgyhvfsb477mnf6jm8a6yfi-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js:10:14604)\n    at EventEmitter.wrapper (node:events:639:12)"}],"sdkProcessingMetadata":{"dynamicSamplingContext":{"environment":"stable","release":"discord-desktop-dcbb79e1f531effaec169ad1d77c64e93126ac26","public_key":"d2558f321dfc7ab68366d8258fd256c7","trace_id":"eefce3e77a62454680bbaa07f75f6a9d","org_id":"64374"}},"debug_meta":{"images":[{"type":"sourcemap","code_file":"app:///bundle.js","debug_id":"f6528b33-5dcc-5067-b933-feb028cc00ef"}]},"extra":{"release_channel":"stable","sentry":{"environment":"stable","release":"discord-desktop-dcbb79e1f531effaec169ad1d77c64e93126ac26","dist":"stable-linux-x64"},"wm":"GNOME,gnome","runtime_environment":"native","display_server":"wayland","distro":"NixOS 26.11 (Zokor)"}}
blackbox: 12/16/2026, 6:28:11 PM GMT+1 2 Discord starting: {"releaseChannel":"stable","sentryDist":"stable-linux-x64","sentryRelease":"discord-desktop-dcbb79e1f531effaec169ad1d77c64e93126ac26","version":"1.0.171","disableUpdater":false}, modulepath: /home/remrot/.config/discord/module_data
[359553:1216/182816.872198:ERROR:content/browser/browser_main_loop.cc:279] GLib-GObject: ../gobject/gsignal.c:2723: instance '0x1fbc01612680' has no handler with id '842'
blackbox: 12/16/2026, 6:28:16 PM GMT+1 3 before-quit
```
### Additional context

_No response_

### System metadata

 -  system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 26.11 (Zokor), 26.11.20261215.1a16474`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/qibg7f1b28b08bib795qxwqvqfbjg50a-source`

### Notify maintainers

@Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex @sophiebsw

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603287

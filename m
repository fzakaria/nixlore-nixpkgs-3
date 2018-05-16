From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode 1.23.0 errors: missing locale C and and missing libxkbfile.so.1
Date: Wed, 16 May 2018 14:48:10 +0000
Message-ID: <40595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40595
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When lunching `vscode --verbose` there a couple errors on my system:
```
[3274:0516/164216.386408:ERROR:browser_main_loop.cc(279)] Gtk: Locale not supported by C library.
	Using the fallback 'C' locale.
[3274:0516/164216.547162:WARNING:audio_manager.cc(295)] Multiple instances of AudioManager detected
[3274:0516/164216.547180:WARNING:audio_manager.cc(254)] Multiple instances of AudioManager detected
Error: libxkbfile.so.1: cannot open shared object file: No such file or directory
    at process.module.(anonymous function) [as dlopen] (ELECTRON_ASAR.js:173:20)
    at Object.Module._extensions..node (module.js:598:18)
    at Object.module.(anonymous function) [as .node] (ELECTRON_ASAR.js:187:18)
    at Module.load (module.js:488:32)
    at tryModuleLoad (module.js:447:12)
    at Function.Module._load (module.js:439:3)
    at Module.require (module.js:498:17)
    at n (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/loader.js:15:513)
    at NativeBinding._init (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/node_modules.asar/native-keymap/index.js:15:22)
    at NativeBinding.onDidChangeKeyboardLayout (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/node_modules.asar/native-keymap/index.js:37:10)
    at Object.exports.onDidChangeKeyboardLayout (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/node_modules.asar/native-keymap/index.js:61:18)
    at e.onDidChangeKeyboardLayout (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:306:50)
    at t.registerListeners (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:481:412)
    at new t (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:478:648)
    at t.create (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:41:430)
    at e._createInstance (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:200:10)
    at e.createInstance (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:199:269)
    at /nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:493:741
    at Object.v [as _notify] (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:82:572)
    at Object.enter (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:85:924)
    at n.Class.derive._oncancel._run (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:87:719)
    at n.Class.derive._oncancel._completed (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:87:160)
    at Server.<anonymous> (/nix/store/qamx54arr6zpy9zryr3q6qf6l7hbw2lj-vscode-1.23.0/lib/vscode/resources/app/out/vs/code/electron-main/main.js:162:331)
    at Object.onceWrapper (events.js:293:19)
    at emitNone (events.js:86:13)
    at Server.emit (events.js:188:7)
    at emitListeningNT (net.js:1290:10)
    at _combinedTickCallback (internal/process/next_tick.js:77:11)
    at process._tickCallback (internal/process/next_tick.js:104:9)
```
### Steps to reproduce
1. install vscode
2. run `vscode --verbose`

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.18, NixOS, 18.03.132268.5f16ba8fb0f (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `"nixos-18.03.132268.5f16ba8fb0f, nixos-unstable-18.09pre139319.1d9330d63a5"`
 - channels(steveej): `""`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40595

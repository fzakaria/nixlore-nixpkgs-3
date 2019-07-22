From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Integrated terminal running zsh crash Visual Studio Code
Date: Mon, 22 Jul 2019 11:53:00 +0000
Message-ID: <65261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65261
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I open the integral terminal in Visual Studio Code it will crash the rendering window and keep crashing even after reloading the window.
Further,if close Visual Studio Code and reopen it tries to reopen the closed window with the terminal ,but instead it goes in the  above crash loop.
Here the log from running from the terminal:
```
code --verbose                                                                                                            
(code:31953): Gtk-WARNING **: 13:40:53.440: Theme parsing error: gtk.css:68:35: The style property GtkButton:child-displacement-x is deprecated and shouldn't be used anymore. It will be removed in a future version

(code:31953): Gtk-WARNING **: 13:40:53.440: Theme parsing error: gtk.css:69:35: The style property GtkButton:child-displacement-y is deprecated and shouldn't be used anymore. It will be removed in a future version
(code:31953): Gtk-WARNING **: 13:40:53.440: Theme parsing error: gtk.css:73:46: The style property GtkScrolledWindow:scrollbars-within-bevel is deprecated and shouldn't be used anymore. It will be removed in a future version
Gtk-Message: 13:40:53.462: Failed to load module "appmenu-gtk-module"
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
[31984:0722/134053.711704:ERROR:sandbox_linux.cc(379)] InitializeSandbox() called with multiple threads in process gpu-process.
[main 2019-07-22T11:40:53.716Z] Starting VS Code
[main 2019-07-22T11:40:53.718Z] from: /nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app
[main 2019-07-22T11:40:53.718Z] args: { _: [],
  diff: false,
  add: false,
  goto: false,
  'new-window': false,
  'reuse-window': false,
  wait: false,
  version: false,
  help: false,
  'list-extensions': false,
  'show-versions': false,
  verbose: true,
  status: false,
  'prof-startup': false,
  'disable-extensions': false,
  'disable-gpu': false,
  logExtensionHostCommunication: false,
  'skip-getting-started': true,
  'skip-release-notes': false,
  'sticky-quickopen': false,
  'disable-restore-windows': false,
  'disable-telemetry': false,
  'disable-updates': false,
  'disable-crash-reporter': false,
  'skip-add-to-recently-opened': false,
  'unity-launch': false,
  'open-url': false,
  nolazy: false,
  issue: false,
  'file-write': false,
  'file-chmod': false,
  'driver-verbose': false,
  force: false,
  'prof-code-loading': false }
[main 2019-07-22T11:40:53.721Z] Resolving machine identifier...
[main 2019-07-22T11:40:53.722Z] Resolved machine identifier: c97f5c7070f36f059478f952a2340e546a3a95606dfc982e4c6b373dd510b57a
[main 2019-07-22T11:40:54.057Z] update#ctor - updates are disabled by user preference
[main 2019-07-22T11:40:54.074Z] [storage state.vscdb] open(/home/paki/.config/Code/User/globalStorage/state.vscdb, retryOnBusy: true)
[main 2019-07-22T11:40:54.074Z] lifecycle (main): phase changed (value: 2)
[main 2019-07-22T11:40:54.074Z] windowsManager#open
[main 2019-07-22T11:40:54.247Z] lifecycle (main): phase changed (value: 3)
[main 2019-07-22T11:40:54.248Z] telemetry/optInStatus { optIn: true }
[main 2019-07-22T11:40:54.249Z] telemetry/machineIdFallback { usingFallbackGuid: false }
[main 2019-07-22T11:40:54.524Z] getShellEnvironment: running on CLI, skipping
[main 2019-07-22T11:40:54.527Z] [storage state.vscdb] Trace (event): SELECT * FROM ItemTable
[main 2019-07-22T11:40:54.531Z] [storage state.vscdb] getItems(): 70 rows
[main 2019-07-22T11:40:54.632Z] [storage state.vscdb] updateItems(): insert(Map(2) {telemetry.lastSessionDate => Mon, 22 Jul 2019 11:38:17 GMT, telemetry.currentSessionDate => Mon, 22 Jul 2019 11:40:54 GMT}), delete(Set(0) {})
[main 2019-07-22T11:40:54.633Z] [storage state.vscdb] Trace (event): BEGIN TRANSACTION
[main 2019-07-22T11:40:54.633Z] [storage state.vscdb] Trace (event): INSERT INTO ItemTable VALUES ('telemetry.lastSessionDate','Mon, 22 Jul 2019 11:38:17 GMT'),('telemetry.currentSessionDate','Mon, 22 Jul 2019 11:40:54 GMT')
[main 2019-07-22T11:40:54.634Z] [storage state.vscdb] Trace (event): END TRANSACTION
[31953:0722/134054.909582:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.101830:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.103292:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.108637:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.108716:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.277708:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.358822:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[main 2019-07-22T11:40:55.359Z] IPC#vscode-workbenchReady
[main 2019-07-22T11:40:55.359Z] windowsService#isFocused 1
[main 2019-07-22T11:40:55.360Z] windowsService#whenSharedProcessReady
[main 2019-07-22T11:40:55.361Z] windowsService#getRecentlyOpened 1
[31953:0722/134055.363757:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.400326:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[main 2019-07-22T11:40:55.439Z] menubarService#updateMenubar 1
[main 2019-07-22T11:40:55.441Z] windowsService#getRecentlyOpened 1
[31953:0722/134055.443155:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.443195:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.443215:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.443242:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.443260:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[main 2019-07-22T11:40:55.449Z] windowsService#startCrashReporter
[31953:0722/134055.468676:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[31953:0722/134055.531486:INFO:CONSOLE(1412)] "%cTRACE", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (1412)
[main 2019-07-22T11:40:55.532Z] windowsService#getRecentlyOpened 1
[main 2019-07-22T11:40:55.597Z] windowsService#setRepresentedFilename 1
[31953:0722/134055.599228:INFO:CONSOLE(3343)] "%c[Extension Host] %cdebugger listening on port 29319", source: file:///nix/store/npcabikb04y5x0g7bp7aprij2jhparij-vscode-1.36.1/lib/vscode/resources/app/out/vs/workbench/workbench.main.js (3343)
[31953:0722/134055.751324:ERROR:channel.cc(642)] Invalid message size: 842019379
[31953:0722/134055.751370:ERROR:render_process_host_impl.cc(4533)] Terminating render process for bad Mojo message: Broker host received malformed messag
[31953:0722/134055.751393:ERROR:bad_message.cc(25)] Terminating renderer for bad IPC message, reason 123
[main 2019-07-22T11:40:56.118Z] [VS Code]: render process crashed!
[main 2019-07-22T11:40:56.186Z] telemetry/windowerror { type: 2 }
[main 2019-07-22T11:41:05.724Z] Lifecycle#window.on('closed') - window ID 1
[main 2019-07-22T11:41:05.724Z] Lifecycle#onWillShutdown.fire()
[main 2019-07-22T11:41:05.735Z] Lifecycle#app.on(window-all-closed)
[main 2019-07-22T11:41:05.735Z] Lifecycle#app.on(before-quit)
[main 2019-07-22T11:41:05.735Z] Lifecycle#onBeforeShutdown.fire()
[main 2019-07-22T11:41:05.736Z] Lifecycle#app.on(will-quit)
[main 2019-07-22T11:41:05.737Z] [storage state.vscdb] close()
```
**To Reproduce**
Steps to reproduce the behavior:
1. Open Visual Studio Code
2. Open the integrated terminal
3. Wait for VSC to recognize the frozen window and offer to reload it
4. VSC keep crashing each time we click on "reload"

**Expected behavior**
The integrated terminal appears,runs smoothly

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.16, NixOS, 19.09pre185259.362be9608c3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre185259.362be9608c3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
-nixpkgs.vscode
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65261

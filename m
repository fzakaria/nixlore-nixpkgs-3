From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_45: fix build
Date: Sat, 19 Dec 2026 23:20:47 +0000
Message-ID: <604789.c7876569670@nixpkgs.nixlore.dev>
In-Reply-To: <604789@nixpkgs.nixlore.dev>
References: <604789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604789#issuecomment-7876569670
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604789`
Commit: `36987bcf1cd4b170b59de283c7889e87af5891dd`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- inav-configurator

  :x: 7 packages failed to build:

- ddm
- mqtt-explorer
- ride
- silverfort-client
- vikunja-desktop
- voicevox
- ytmdesktop

  :white_check_mark: 101 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- aonsoku
- appium-inspector
- ariang-native
- bilibili
- bitfocus-companion
- bitwarden-desktop
- bitwarden-directory-connector
- blink-electron
- blockbench
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- cheating-daddy
- cherry-studio
- deezer-desktop
- deltachat-desktop
- electron (electron_45)
- electron-fiddle
- equibop
- expresslrs-configurator
- fastmail-desktop
- fcast-receiver
- figma-linux
- filen-desktop
- flaci
- folia-major
- frama-c-gui
- gdlauncher-carbon
- github-desktop
- goofcord
- google-chat-linux
- graphest
- gridtracker2
- headlamp
- headset
- isabelle
- isabelle-components.isabelle-linter
- itch
- joplin-desktop
- kando
- kopia-ui
- kuro
- losslesscut
- marktext
- morgen
- mullvad-vpn
- nethack-3d
- nix-tour
- openfortivpn-webview
- parula
- pear-desktop
- penpot-desktop
- podman-desktop
- pritunl-client
- proton-pass
- protonmail-desktop
- raindrop
- recordly
- repath-studio
- revolt-desktop
- session-desktop
- shiru
- shogihome
- sieve-editor-gui
- signal-desktop
- siyuan
- slacky
- slimevr
- sparkle
- standardnotes
- stretchly
- teams-for-linux
- terra-station
- tetrio-desktop
- thorium-reader
- threema-desktop
- tlaps
- trilium-desktop
- twinejs
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- vesktop
- waypaper-engine
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- wire-desktop
- yandex-music
- z-library-desktop
- zepp-simulator
- zulip

---

Error logs: `x86_64-linux`

mqtt-explorer
<pre>
ReferenceError: require is not defined in ES module scope, you can use import instead
    at file:///build/source/app/node_modules/yargs/yargs:3:69
    at #evaluateSync (node:internal/modules/esm/module_job:702:24)
    at ModuleJobSync.runSync (node:internal/modules/esm/module_job:717:43)
    at ModuleLoader.importSyncForRequire (node:internal/modules/esm/loader:356:47)
    at loadESMFromCJS (node:internal/modules/cjs/loader:1786:24)
    at Module._compile (node:internal/modules/cjs/loader:1950:5)
    at Object..js (node:internal/modules/cjs/loader:2108:10)
    at Module.load (node:internal/modules/cjs/loader:1690:32)
    at Module._load (node:internal/modules/cjs/loader:1480:12)
    at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)

Node.js v26.15.1
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

ride
<pre>npm error /nix/store/rbflbxxfk33xms0jpw3ybj48dy10fqdf-nodejs-26.15.1-source/include/node/node.h:1409:3: note: in expansion of macro &#x27;NODE_MODULE_X&#x27;
npm error  1409 |   NODE_MODULE_X(modname, regfunc, NULL, 0)  // NOLINT (readability/null_usage)
npm error       |   ^~~~~~~~~~~~~
npm error ../src/binding.cc:152:1: note: in expansion of macro &#x27;NODE_MODULE&#x27;
npm error   152 | NODE_MODULE(cpufeatures, init)
npm error       | ^~~~~~~~~~~
npm error make: *** [cpufeatures.target.mk:117: Release/obj.target/cpufeatures/src/binding.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/hhzhncar634jfmf4fzc7q3p16mkgjlka-nodejs-slim-26.15.1-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Linux 6.18.68
npm error gyp ERR! command &quot;/nix/store/q2wgv6lhpi150dfx867gvjcb2fzqrmi5-nodejs-slim-26.15.1/bin/node&quot; &quot;/nix/store/hhzhncar634jfmf4fzc7q3p16mkgjlka-nodejs-slim-26.15.1-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /build/source/node_modules/cpu-features
npm error gyp ERR! node -v v26.15.1
npm error gyp ERR! node-gyp -v v12.4.0
npm error gyp ERR! $npm_package_name cpu-features
npm error gyp ERR! $npm_package_version 0.0.8
npm error gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/k4m37gfjwhrhq58xwi2icfka0bjbxm29-ride-4.6.4265-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

ytmdesktop
<pre>✔ Building src/renderer/windows/settings/preload.ts target
✔ Building src/renderer/windows/main/preload.ts target
✔ Building src/renderer/ytmview/preload.ts target
✔ Built target renderer
✔ Building renderer targets...
✔ Building src/main/index.ts target
✔ Building main and preload targets...
✔ [plugin-vite] Building production Vite bundles
✔ Running prePackage hook
✔ Running packaging hooks
❯ Packaging application
› Determining targets...
❯ Packaging for x64 on linux
❯ Copying files
❯ Preparing native dependencies
❯ Finalizing package
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: missing destination file operand after &#x27;/nix/store/v6csxmgj4ln3z4d0wlm0hjmf8h3df7cv-ytmdesktop-2.0.12/share/ytmdesktop&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>

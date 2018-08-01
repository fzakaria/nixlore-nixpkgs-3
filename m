From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Oni (react based IDE)
Date: Wed, 01 Aug 2018 08:42:58 +0000
Message-ID: <38231.c409498923@nixpkgs.nixlore.dev>
In-Reply-To: <38231@nixpkgs.nixlore.dev>
References: <38231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-409498923
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got impatient (had problems with neovim quickfix and wanted to see if we could have sthg better in Oni) and tried the instructions from https://github.com/NixOS/nixpkgs/issues/38231#issuecomment-386391109 to oni master 25ab4a2dc171d0974972172615b97c2ff0a423f2 but it failed with:
```
[snip]
[nix-shell:/mnt/ext/oni]$ node_modules/.bin/electron-rebuild -v $(electron --version)
✔ Rebuild Complete

[nix-shell:/mnt/ext/oni]$ yarn build
yarn run v1.9.2
$ yarn run build:browser && yarn run build:webview_preload && yarn run build:main && yarn run build:plugins && yarn run build:cli
$ webpack --config browser/webpack.production.config.js
Hash: 18ed63358705f831fe3b
Version: webpack 4.6.0
Time: 31289ms
Built at: 2018-08-01 17:32:23
           Asset       Size  Chunks             Chunk Names
    13.bundle.js   2.44 KiB      13  [emitted]  
vendor.bundle.js   1.09 MiB       0  [emitted]  vendor
     2.bundle.js   1.06 KiB       2  [emitted]  
     3.bundle.js   1.28 KiB       3  [emitted]  
     4.bundle.js   3.79 KiB       4  [emitted]  
     5.bundle.js   4.01 KiB       5  [emitted]  
     6.bundle.js    2.7 KiB       6  [emitted]  
     7.bundle.js   3.13 KiB       7  [emitted]  
     8.bundle.js   11.5 KiB       8  [emitted]  
     9.bundle.js   6.11 KiB       9  [emitted]  
    10.bundle.js    364 KiB      10  [emitted]  
    11.bundle.js   15.3 KiB      11  [emitted]  
    12.bundle.js  996 bytes      12  [emitted]  
     1.bundle.js   90.9 KiB       1  [emitted]  
    14.bundle.js   1.01 KiB      14  [emitted]  
    15.bundle.js   1.96 KiB      15  [emitted]  
    16.bundle.js    2.8 KiB      16  [emitted]  
    17.bundle.js   2.39 KiB      17  [emitted]  
    18.bundle.js   1.05 KiB      18  [emitted]  
    19.bundle.js   18.4 KiB      19  [emitted]  
    20.bundle.js   1.14 KiB      20  [emitted]  
    21.bundle.js  556 bytes      21  [emitted]  
    22.bundle.js   1.76 KiB      22  [emitted]  
    23.bundle.js   27.2 KiB      23  [emitted]  
    24.bundle.js   17.5 KiB      24  [emitted]  
       bundle.js   85.7 KiB      25  [emitted]  main
Entrypoint main = bundle.js
  [6] external "electron" 42 bytes {25} [built]
 [20] ./browser/src/Utility.ts 5.63 KiB {25} [built]
 [39] ./browser/src/App.ts 15.6 KiB {25} [built]
 [58] ./browser/src/Services/CommandManager.ts 2.21 KiB {0} [built]
[158] ./browser/src/index.tsx 1 KiB {25} [built]
[159] multi ./browser/src/index.tsx 28 bytes {25} [built]
[173] ./browser/src/UI/Shell/index.ts + 11 modules 19.3 KiB {0} [built]
      | ./browser/src/UI/Shell/index.ts 25 bytes [built]
      | ./browser/src/UI/Shell/Shell.tsx 1.96 KiB [built]
      | ./browser/src/UI/Shell/ShellReducer.ts 1.97 KiB [built]
      | ./browser/src/UI/Shell/ShellView.tsx 2.91 KiB [built]
      | ./browser/src/UI/Shell/ShellActionCreators.ts 1.68 KiB [built]
      | ./browser/src/UI/Shell/OverlayView.tsx 588 bytes [built]
      |     + 6 hidden modules
[175] ./browser/src/Services/Themes/index.ts + 2 modules 12.9 KiB {0} [built]
      | ./browser/src/Services/Themes/index.ts 1.35 KiB [built]
      | ./browser/src/Services/Themes/ThemeManager.ts 9.03 KiB [built]
      | ./browser/src/Services/Themes/ThemeLoader.ts 2.51 KiB [built]
[176] ./browser/src/Services/Workspace/index.ts + 2 modules 8.49 KiB {0} [built]
      | ./browser/src/Services/Workspace/index.ts 71 bytes [built]
      | ./browser/src/Services/Workspace/WorkspaceConfiguration.ts 1.86 KiB [built]
      | ./browser/src/Services/Workspace/Workspace.ts 6.49 KiB [built]
[177] ./browser/src/Services/Sneak/index.tsx + 3 modules 9.23 KiB {0} [built]
      | ./browser/src/Services/Sneak/index.tsx 2.05 KiB [built]
      | ./browser/src/Services/Sneak/SneakStore.ts 1.44 KiB [built]
      | ./browser/src/Services/Sneak/Sneak.tsx 2.98 KiB [built]
      | ./browser/src/Services/Sneak/SneakView.tsx 2.71 KiB [built]
[178] ./browser/src/Services/TokenColors.ts 1.78 KiB {0} [built]
[179] ./browser/src/Services/Completion/CompletionProviders.ts 2.77 KiB {0} [built]
[183] ./browser/src/Services/Menu/index.ts + 4 modules 11.4 KiB {0} [built]
      | ./browser/src/Services/Menu/index.ts 333 bytes [built]
      | ./browser/src/Services/Menu/MenuComponent.tsx 6.37 KiB [built]
      | ./browser/src/Services/Menu/Menu.ts 4.09 KiB [built]
      | ./browser/src/Services/Menu/PinnedIconView.tsx 293 bytes [built]
      |     + 1 hidden module
[184] ./browser/src/Services/Sidebar/index.ts + 4 modules 17.5 KiB {0} [built]
      | ./browser/src/Services/Sidebar/index.ts 1.38 KiB [built]
      | ./browser/src/Services/Sidebar/SidebarStore.ts 6.85 KiB [built]
      | ./browser/src/Services/Sidebar/SidebarContentSplit.tsx 4.11 KiB [built]
      | ./browser/src/Services/Sidebar/SidebarSplit.tsx 785 bytes [built]
      | ./browser/src/Services/Sidebar/SidebarView.tsx 4.29 KiB [built]
[220] ./browser/src/Services/Debug.ts 1.68 KiB {20} [built]
    + 1519 hidden modules

WARNING in ./node_modules/shell-env/node_modules/cross-spawn/index.js
Module not found: Error: Can't resolve 'spawn-sync' in '/mnt/ext/oni/node_modules/shell-env/node_modules/cross-spawn'
 @ ./node_modules/shell-env/node_modules/cross-spawn/index.js 32:26-47
 @ ./node_modules/shell-env/node_modules/execa/index.js
 @ ./node_modules/shell-env/index.js
 @ ./browser/src/Plugins/Api/Process.ts
 @ ./browser/src/Plugins/PluginInstaller.ts
 @ ./browser/src/Plugins/PluginManager.ts
 @ ./browser/src/App.ts
 @ ./browser/src/index.tsx
 @ multi ./browser/src/index.tsx
$ cd webview_preload && tsc -p tsconfig.json
$ cd main && tsc -p tsconfig.json
$ run-p build:plugin:*
$ cd vim/core/oni-plugin-typescript && yarn run build
$ cd extensions/oni-plugin-markdown-preview && yarn run build
$ cd vim/core/oni-plugin-git && yarn run build
$ cd extensions/oni-plugin-quickopen && yarn run build
warning package.json: No license field
warning package.json: No license field
warning package.json: No license field
$ npm install && tsc
warning package.json: No license field
$ rimraf lib && tsc
$ rimraf lib && tsc
$ rimraf lib && tsc
npm notice created a lockfile as package-lock.json. You should commit this file.
npm WARN oni-plugin-typescript@0.0.1 No description
npm WARN oni-plugin-typescript@0.0.1 No repository field.
npm WARN oni-plugin-typescript@0.0.1 No license field.

added 6 packages in 0.806s
src/index.tsx(124,48): error TS2339: Property 'reset' does not exist on type 'SimpleGit'.
src/index.tsx(134,48): error TS2339: Property 'reset' does not exist on type 'SimpleGit'.
src/index.tsx(161,57): error TS2339: Property 'commit' does not exist on type 'SimpleGit'.
error Command failed with exit code 2.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
ERROR: "build:plugin:oni-plugin-git" exited with 1.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.


```

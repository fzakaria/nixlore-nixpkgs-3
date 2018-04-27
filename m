From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-2.10.5: initial commit
Date: Fri, 27 Apr 2018 15:49:44 +0000
Message-ID: <39604.c385012480@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604#issuecomment-385012480
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation builds just fine (with sandboxing). I did get the following build output:
```
cannot find section .interp
cannot find section .interp
not an ELF executable
not an ELF executable
not an ELF executable
not an ELF executable
not an ELF executable
not an ELF executable
not an ELF executable
not an ELF executable
```
I successfully ran the app from the .desktop file (inside of a vm built with `nixos-rebuild build-vm`) and also from the commandline. I did get this error regarding a missing file:
```
$ rocketchat
Checking for update
Error: Error: ENOENT: no such file or directory, open '/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app-update.yml'
    at /nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/node_modules/electron-updater/src/AppUpdater.ts:370:27
    at Generator.next (<anonymous>)
From previous event:
    at AppImageUpdater.loadUpdateConfig (/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/node_modules/electron-updater/out/AppUpdater.js:395:11)
    at Lazy.AppUpdater.configOnDisk.Lazy [as creator] (/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/node_modules/electron-updater/src/AppUpdater.ts:132:43)
    at Lazy.get value [as value] (/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/node_modules/lazy-val/src/main.ts:18:23)
    at /nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/node_modules/electron-updater/src/AppUpdater.ts:281:33
    at Generator.next (<anonymous>)
From previous event:
    at AppImageUpdater.doCheckForUpdates (/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/node_modules/electron-updater/out/AppUpdater.js:353:11)
    at /nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/node_modules/electron-updater/src/AppUpdater.ts:264:25
    at Generator.next (<anonymous>)
    at runCallback (timers.js:781:20)
    at tryOnImmediate (timers.js:743:5)
    at processImmediate [as _immediateCallback] (timers.js:714:5)
From previous event:
    at AppImageUpdater._checkForUpdates (/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/node_modules/electron-updater/out/AppUpdater.js:307:11)
    at AppImageUpdater.checkForUpdates (/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/node_modules/electron-updater/src/AppUpdater.ts:213:35)
    at checkForUpdates (/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/app/background.js:391:37)
    at afterMainWindow (/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/app/background.js:516:5)
    at App.<anonymous> (/nix/store/ryvzhlz8a2inm26aw2q04ygrj0r5vz6x-rocketchat-2.10.5/lib/rocketchat/resources/app.asar/app/background.js:606:5)
    at emitTwo (events.js:130:20)
    at App.emit (events.js:213:7)
```

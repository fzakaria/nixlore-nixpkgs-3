From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dota 2 no longer starts on Steam
Date: Sat, 28 Mar 2020 15:49:59 +0000
Message-ID: <83603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83603
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I launch Dota 2 from steam which used to work when I last tried it a couple months ago, the game just exits with no information. Launching steam from the command line yields this information:

```
GameAction [AppID 570, ActionID 3] : LaunchApp changed task to UpdatingAppInfo with ""
GameAction [AppID 570, ActionID 3] : LaunchApp changed task to ProcessingInstallScript with ""
GameAction [AppID 570, ActionID 3] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 570, ActionID 3] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 570, ActionID 3] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 570, ActionID 3] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 570, ActionID 3] : LaunchApp continues with user response "CreatingProcess"
Game update: AppID 570 "", ProcID 13881, IP 0.0.0.0:0
Starting app 570
>>> Adding process 13881 for game ID 570
ERROR: ld.so: object '/home/tristan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' fro
m LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 570, ActionID 3] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/tristan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' fro
m LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/tristan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' fro
m LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pid 13883 != 13882, skipping destruction (fork without exec?)
ERROR: ld.so: object '/home/tristan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' fro
m LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/tristan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' fro
m LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/tristan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' fro
m LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 570, ActionID 3] : LaunchApp changed task to Completed with ""
>>> Adding process 13882 for game ID 570
>>> Adding process 13884 for game ID 570
ERROR: ld.so: object '/home/tristan/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' fro
m LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
>>> Adding process 13885 for game ID 570
>>> Adding process 13886 for game ID 570
Using breakpad crash handler
[S_API] SteamAPI_Init(): Loaded '/home/tristan/.local/share/Steam/linux64/steamclient.so' OK.
Game update: AppID 570 "", ProcID 13885, IP 0.0.0.0:0
RecordSteamInterfaceCreation (PID 13885): SteamUtils009 / Utils
Setting breakpad minidump AppID = 570
Forcing breakpad minidump interfaces to load
Looking up breakpad interfaces from steamclient
Calling BreakpadMiniDumpSystemInit
Looking up breakpad interfaces from steamclient
Calling BreakpadMiniDumpSystemInit
RecordSteamInterfaceCreation (PID 13885): SteamUser020 / User
Steam_SetMinidumpSteamID:  Caching Steam ID:  76561198046220408 [API loaded yes]
Steam_SetMinidumpSteamID:  Setting Steam ID:  76561198046220408
RecordSteamInterfaceCreation (PID 13885): SteamUtils009 /
RecordSteamInterfaceCreation (PID 13885): SteamUser020 /
Setting breakpad minidump AppID = 373300
RecordSteamInterfaceCreation (PID 13885): SteamFriends017 /
RecordSteamInterfaceCreation (PID 13885): SteamMatchMaking009 /
RecordSteamInterfaceCreation (PID 13885): SteamMatchGameSearch001 /
RecordSteamInterfaceCreation (PID 13885): SteamMatchMakingServers002 /
RecordSteamInterfaceCreation (PID 13885): STEAMUSERSTATS_INTERFACE_VERSION011 /
RecordSteamInterfaceCreation (PID 13885): STEAMAPPS_INTERFACE_VERSION008 /
RecordSteamInterfaceCreation (PID 13885): SteamNetworking005 /
RecordSteamInterfaceCreation (PID 13885): STEAMREMOTESTORAGE_INTERFACE_VERSION014 /
RecordSteamInterfaceCreation (PID 13885): STEAMSCREENSHOTS_INTERFACE_VERSION003 /
RecordSteamInterfaceCreation (PID 13885): STEAMHTTP_INTERFACE_VERSION003 /
RecordSteamInterfaceCreation (PID 13885): SteamController007 /
RecordSteamInterfaceCreation (PID 13885): STEAMUGC_INTERFACE_VERSION013 /
RecordSteamInterfaceCreation (PID 13885): STEAMAPPLIST_INTERFACE_VERSION001 /
RecordSteamInterfaceCreation (PID 13885): STEAMMUSIC_INTERFACE_VERSION001 /
RecordSteamInterfaceCreation (PID 13885): STEAMMUSICREMOTE_INTERFACE_VERSION001 /
RecordSteamInterfaceCreation (PID 13885): STEAMHTMLSURFACE_INTERFACE_VERSION_005 /
RecordSteamInterfaceCreation (PID 13885): STEAMINVENTORY_INTERFACE_V003 /
RecordSteamInterfaceCreation (PID 13885): STEAMVIDEO_INTERFACE_V002 /
RecordSteamInterfaceCreation (PID 13885): STEAMTV_INTERFACE_V001 /
RecordSteamInterfaceCreation (PID 13885): STEAMPARENTALSETTINGS_INTERFACE_VERSION001 /
RecordSteamInterfaceCreation (PID 13885): SteamInput001 /
ERROR: ld.so: object '/home/tristan/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' fro
m LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
crash_20200328114414_1.dmp[13893]: Uploading dump (out-of-process)
/tmp/dumps/crash_20200328114414_1.dmp
>>> Adding process 13892 for game ID 570
/home/tristan/.local/share/Steam/steamapps/common/dota 2 beta/game/dota.sh: line 104: 13885 Se
gmentation fault      (core dumped) ${STEAM_RUNTIME_PREFIX} ${GAME_DEBUGGER} "${GAMEROOT}"/${G
AMEEXE} "$@"
crash_20200328114414_1.dmp[13893]: Finished uploading minidump (out-of-process): success = yes
crash_20200328114414_1.dmp[13893]: response: Discarded=1
crash_20200328114414_1.dmp[13893]: file ''/tmp/dumps/crash_20200328114414_1.dmp'', upload yes:
 ''Discarded=1''
pid 13893 != 13892, skipping destruction (fork without exec?)
Game removed: AppID 570 "", ProcID 13885
Game 570 created interface STEAMAPPLIST_INTERFACE_VERSION001 /
Game 570 created interface STEAMAPPS_INTERFACE_VERSION008 /
Game 570 created interface STEAMHTMLSURFACE_INTERFACE_VERSION_005 /
Game 570 created interface STEAMHTTP_INTERFACE_VERSION003  /
Game 570 created interface STEAMINVENTORY_INTERFACE_V003 /
Game 570 created interface STEAMMUSICREMOTE_INTERFACE_VERSION001 /
Game 570 created interface STEAMMUSIC_INTERFACE_VERSION001 /
Game 570 created interface STEAMPARENTALSETTINGS_INTERFACE_VERSION001 /
Game 570 created interface STEAMREMOTESTORAGE_INTERFACE_VERSION014 /
Game 570 created interface STEAMSCREENSHOTS_INTERFACE_VERSION003 /
Game 570 created interface STEAMTV_INTERFACE_V001 /
Game 570 created interface STEAMUGC_INTERFACE_VERSION013 /
Game 570 created interface STEAMUSERSTATS_INTERFACE_VERSION011 /
Game 570 created interface STEAMVIDEO_INTERFACE_V002 /
Game 570 created interface SteamController007 /
Game 570 created interface SteamFriends017 /
Game 570 created interface SteamInput001 /
Game 570 created interface SteamMatchGameSearch001 /
Game 570 created interface SteamMatchMaking009 /
Game 570 created interface SteamMatchMakingServers002 /
Game 570 created interface SteamNetworking005 /
Game 570 created interface SteamUser020 /
Game 570 created interface SteamUser020 / User
Game 570 created interface SteamUtils009 /
Game 570 created interface SteamUtils009 / Utils
Game 570 method call count for IClientUser::GetSteamID : 4
Game 570 method call count for IClientUtils::GetAppID : 28
Game 570 method call count for IClientUtils::RecordSteamInterfaceCreation : 25
Game 570 method call count for IClientUtils::GetSteamUILanguage : 1
Game 570 method call count for IClientAppManager::GetAppStateInfo : 1
Game 570 method call count for IClientAppManager::GetCurrentLanguage : 1
Uploaded AppInterfaceStats to Steam
Exiting app 570
```


**To Reproduce**
Steps to reproduce the behavior:
1. Install Steam
2. Install Dota 2 on Steam
3. Launch Dota 2 on Steam

**Expected behavior**
Dota 2 Launches

**Additional context**
```
[tristan@Helia:~]$ ldd /home/tristan/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so
        linux-vdso.so.1 (0x00007ffef67e8000)
        libGL.so.1 => not found
        librt.so.1 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/librt.so.1 (0
x00007fa992b5f000)
        libdl.so.2 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libdl.so.2 (0
x00007fa992b5a000)
        libstdc++.so.6 => not found
        libpthread.so.0 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libpthre
ad.so.0 (0x00007fa992b39000)
        /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x0
0007fa992da8000)
        libm.so.6 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libm.so.6 (0x0
0007fa9929f9000)
        libc.so.6 => /nix/store/9rabxvqbv0vgjmydiv59wkz768b5fmbc-glibc-2.30/lib/libc.so.6 (0x0
0007fa992838000)
```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 20.09pre218482.3320a06049f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre218482.3320a06049f"`
 - channels(tristan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83603

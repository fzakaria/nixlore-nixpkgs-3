From: "au-phiware" <au-phiware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: games cannot find `libsteam_api.so` in root of game folder
Date: Sat, 25 Jan 2020 03:50:11 +0000
Message-ID: <40209.c578373788@nixpkgs.nixlore.dev>
In-Reply-To: <40209@nixpkgs.nixlore.dev>
References: <40209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40209#issuecomment-578373788
X-GitHub-Login: au-phiware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem with "You Have to Win the Game", when attempting to launch the console shows:

```
STEAM_RUNTIME_HEAVY: ./steam-runtime-heavy
./steamwebhelper: symbol lookup error: ./libcef.so: undefined symbol: FcConfigGetSysRoot
Launching appid 286100
GameAction [AppID 286100, ActionID 1] : LaunchApp changed task to BPMHybridOverlay10ftShutdown with ""
GameAction [AppID 286100, ActionID 1] : LaunchApp changed task to ProcessingInstallScript with ""
Slow image load - /home/corin/.local/share/Steam/tenfoot/resource/images/library/play_action_modal_mask.png (dimensions 1920x1080, took 28 msec)
GameAction [AppID 286100, ActionID 1] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 286100, ActionID 1] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 286100, ActionID 1] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 286100, ActionID 1] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 286100, ActionID 1] : LaunchApp continues with user response "CreatingProcess"
Opted-in Controller Mask for AppId 286100: 0
Game update: AppID 286100 "", ProcID 22894, IP 0.0.0.0:0
Starting app 286100
Installing breakpad exception handler for appid(steam)/version(1579321278)
>>> Adding process 22894 for game ID 286100
ERROR: ld.so: object '/home/corin/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
GameAction [AppID 286100, ActionID 1] : LaunchApp changed task to WaitingGameWindow with ""
GameAction [AppID 286100, ActionID 1] : LaunchApp changed task to Completed with ""
ERROR: ld.so: object '/home/corin/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
/home/corin/.local/share/Steam/steamapps/common/You Have to Win the Game/TheGame_NFML: error while loading shared libraries: libsteam_api.so: cannot open shared object file: No such file or directory
>>> Adding process 22895 for game ID 286100
Game removed: AppID 286100 "", ProcID 22894 
Uploaded AppInterfaceStats to Steam
Exiting app 286100
No cached sticky mapping in ActivateActionSet.
```

I checked the game folder and it already contains a `Launch.sh` file:

```
LD_LIBRARY_PATH=.
export LD_LIBRARY_PATH
./TheGame_NFML
```

Does steam use this script?

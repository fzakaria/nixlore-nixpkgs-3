From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer starts on Steam
Date: Mon, 30 Mar 2020 22:52:10 +0000
Message-ID: <83603.c606293067@nixpkgs.nixlore.dev>
In-Reply-To: <83603@nixpkgs.nixlore.dev>
References: <83603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83603#issuecomment-606293067
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same message about `gameoverlayrenderer.so` with a different game (The Stanley Parable demo). However mine fails with an error about creating a GL context:

Output
```
GameAction [AppID 247750, ActionID 2] : LaunchApp changed task to ProcessingInstallScript with ""
GameAction [AppID 247750, ActionID 2] : LaunchApp changed task to SynchronizingCloud with ""
GameAction [AppID 247750, ActionID 2] : LaunchApp changed task to SiteLicenseSeatCheckout with ""
GameAction [AppID 247750, ActionID 2] : LaunchApp changed task to CreatingProcess with ""
GameAction [AppID 247750, ActionID 2] : LaunchApp waiting for user response to CreatingProcess ""
GameAction [AppID 247750, ActionID 2] : LaunchApp continues with user response "CreatingProcess"
Game update: AppID 247750 "", ProcID 57779, IP 0.0.0.0:0
ERROR: ld.so: object '/home/nadrieril/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/nadrieril/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pid 57781 != 57780, skipping destruction (fork without exec?)
ERROR: ld.so: object '/home/nadrieril/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/nadrieril/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Starting app 247750
>>> Adding process 57779 for game ID 247750
GameAction [AppID 247750, ActionID 2] : LaunchApp changed task to WaitingGameWindow with ""
ERROR: ld.so: object '/home/nadrieril/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
GameAction [AppID 247750, ActionID 2] : LaunchApp changed task to Completed with ""
>>> Adding process 57780 for game ID 247750
>>> Adding process 57782 for game ID 247750
>>> Adding process 57783 for game ID 247750
>>> Adding process 57784 for game ID 247750
libGL error: MESA-LOADER: failed to open i965 (search paths /run/opengl-driver-32/lib/dri)
libGL error: failed to load driver: i965
libGL error: MESA-LOADER: failed to open i965 (search paths /run/opengl-driver-32/lib/dri)
libGL error: failed to load driver: i965
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver-32/lib/dri)
libGL error: failed to load driver: swrast
SDL video target is 'x11'

Failed to create GL context: Could not create GL context
Game removed: AppID 247750 "", ProcID 57779
Uploaded AppInterfaceStats to Steam
Exiting app 247750
No cached sticky mapping in ActivateActionSet.
```

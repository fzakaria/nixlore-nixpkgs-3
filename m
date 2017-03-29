From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Wed, 29 Mar 2017 14:47:52 +0000
Message-ID: <23034.c290113827@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-290113827
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood I've done some more testing and it seems that this patch fixes some games, but it appears to break Team Fortress 2. Other Source Engine games (Counter Strike: Global Offensive, Portal 2) work fine.

```
ExecSteamURL: "steam://rungameid/440"
Game update: AppID 440 "Team Fortress 2", ProcID 30705, IP 0.0.0.0:0
>>> Adding process 30705 for game ID 440
ERROR: ld.so: object '/nix/store/imw06i22k7hd3zpvkxf9vakmhrgzdsg3-openssl-1.0.2k/lib/libcrypto.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/tjg/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/nix/store/imw06i22k7hd3zpvkxf9vakmhrgzdsg3-openssl-1.0.2k/lib/libcrypto.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/tjg/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
pid 30707 != 30706, skipping destruction (fork without exec?)
ERROR: ld.so: object '/nix/store/imw06i22k7hd3zpvkxf9vakmhrgzdsg3-openssl-1.0.2k/lib/libcrypto.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/tjg/.local/share/Steam/ubuntu12_32/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
ERROR: ld.so: object '/home/tjg/.local/share/Steam/ubuntu12_64/gameoverlayrenderer.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS64): ignored.
>>> Adding process 30706 for game ID 440
>>> Adding process 30708 for game ID 440
>>> Adding process 30709 for game ID 440
SDL video target is 'x11'
SDL video target is 'x11'
/run/media/tjg/Scratch/SteamLibrary/steamapps/common/Team Fortress 2/hl2.sh: line 72: 30709 Segmentation fault      ${GAME_DEBUGGER} "${GAMEROOT}"/${GAMEEXE} "$@"
Installing breakpad exception handler for appid(gameoverlayui)/version(20170328000845)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
Game removed: AppID 440 "Team Fortress 2", ProcID 30709 
No cached sticky mapping in ActivateActionSet.Installing breakpad exception handler for appid(gameoverlayui)/version(1.0)
```

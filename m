From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer starts on Steam
Date: Sun, 13 Nov 2022 06:50:14 +0000
Message-ID: <83603.c1312652937@nixpkgs.nixlore.dev>
In-Reply-To: <83603@nixpkgs.nixlore.dev>
References: <83603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83603#issuecomment-1312652937
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gameoverlay log message is benign. It's just trying to load the 64bit one unconditionally and that fails (somewhat) gracefully in 32bit games but produces a log message.

The actual issue is that the game segfaults:

```
/home/tristan/.local/share/Steam/steamapps/common/dota 2 beta/game/dota.sh: line 104: 13885 Segmentation fault      (core dumped) ${STEAM_RUNTIME_PREFIX} ${GAME_DEBUGGER} "${GAMEROOT}"/${GAMEEXE} "$@"
```

@starcraft66 you mentioned that you only experience this issue under wayland/sway. Make sure you haven't set `SDL_VIDEODRIVER=wayland` unconditionally. For most games on Steam, it should still be X11 because they can't actually do wayland properly and a segfault could be a result of that.  
Don't globally set that variable as the sway wiki stupidly suggests.

Can anyone reproduce this issue with `SDL_VIDEODRIVER=x11`?

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblcf: 0.5.3 -> 0.5.4
Date: Fri, 09 Nov 2018 20:37:10 +0000
Message-ID: <50061.c437487822@nixpkgs.nixlore.dev>
In-Reply-To: <50061@nixpkgs.nixlore.dev>
References: <50061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50061#issuecomment-437487822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50061&attempt_id=261a0247-bf0f-402a-b62c-77668bb60faa)

Attempted: easyrpg-player

Partial log (click to expand)
```
/build/source/src/game_actor.cpp: In member function 'virtual int Game_Actor::GetBattleAnimationId() const':
/build/source/src/game_actor.cpp:1114:17: error: 'class RPG::SaveActor' has no member named 'changed_class'
   if (GetData().changed_class && GetClass()) {
                 ^~~~~~~~~~~~~
make[2]: *** [CMakeFiles/EasyRPG_Player_Static.dir/build.make:427: CMakeFiles/EasyRPG_Player_Static.dir/src/game_actor.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:184: CMakeFiles/EasyRPG_Player_Static.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/p2m87k6f92fl1ifs5za8ms1a0vdwqjpn-easyrpg-player-0.5.3.drv' failed with exit code 2
error: build of '/nix/store/p2m87k6f92fl1ifs5za8ms1a0vdwqjpn-easyrpg-player-0.5.3.drv' failed
```

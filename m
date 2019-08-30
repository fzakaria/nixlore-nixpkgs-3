From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemode: init at 1.4
Date: Fri, 30 Aug 2019 18:58:52 +0000
Message-ID: <67779.rc319639797@nixpkgs.nixlore.dev>
In-Reply-To: <67779.rc319616124@nixpkgs.nixlore.dev>
References: <67779@nixpkgs.nixlore.dev> <67779.rc319616124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67779#discussion_r319639797
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamemode/gamemoderun.patch b/pkgs/games/gamemode/gamemoderun.patch
> @@ -0,0 +1,15 @@
> [...]
> + 
> ++GAMEMODE="@GAMEMODE_PREFIX@/\$LIB/"
> ++
> + LD_PRELOAD="${GAMEMODEAUTO}${LD_PRELOAD:+:$LD_PRELOAD}"
> ++LD_LIBRARY_PATH="${GAMEMODE}${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
> + 
> +-exec $GAMEMODERUNEXEC env LD_PRELOAD="${LD_PRELOAD}" "$@"
> ++exec $GAMEMODERUNEXEC env LD_PRELOAD="${LD_PRELOAD}" LD_LIBRARY_PATH="${LD_LIBRARY_PATH}" "$@"

Looks like it gets linked against using dlsym, so setting LD_LIBRRY_PATH is still necessary.

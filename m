From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf/setup-hook.sh removes runtimeDependencies added by autoPatchelfHook
Date: Sun, 15 Jul 2018 02:32:32 +0000
Message-ID: <43082.c405062920@nixpkgs.nixlore.dev>
In-Reply-To: <43082@nixpkgs.nixlore.dev>
References: <43082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43082#issuecomment-405062920
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, I had that problem as well already so I usually use [`dontPatchELF`](https://github.com/openlab-aux/vuizvui/blob/753d37c21993283ac93352adb0c01a0cddce186d/pkgs/games/build-support/build-game.nix#L46).

Maybe the `patchelf` hook needs to check something like `keepRPaths` which then can be set by `autoPatchelfHook`.

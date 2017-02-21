From: "SuzanneSoy" <SuzanneSoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crack-attack: enable sound support in the crack-attack game.
Date: Tue, 21 Feb 2017 15:43:03 +0000
Message-ID: <22905.c281381485@nixpkgs.nixlore.dev>
In-Reply-To: <22905@nixpkgs.nixlore.dev>
References: <22905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22905#issuecomment-281381485
X-GitHub-Login: SuzanneSoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Thanks for the help. I had omitted the `nix.` prefix when adding `useSandbox` to my `/etc/nixos/configure.nix`. I still can't reproduce the error, and noticed that on the Travis build, the following flags are omitted (but they are used when I build locally). I don't know why this happens, it's as if nix ignores some of the `buildInputs`.

```
-I/nix/store/3r7hrfi9ywgbx7wpv1kpjy8w2855p7ak-SDL-1.2.15-dev/include/SDL -I/nix/store/3r7hrfi9ywgbx7wpv1kpjy8w2855p7ak-SDL-1.2.15-dev/include/SDL -I/nix/store/lr4p15vdd35ixb3i1x1f25pf4k9aq75n-SDL_mixer-1.2.12/include/SDL -D_GNU_SOURCE=1 -D_REENTRANT
```

Several other games use the hack you mentioned, so I added this to `crack-attack`'s `default.nix` too, this should hopefully be enough.

```
NIX_CFLAGS_COMPILE = "-I${SDL.dev}/include/SDL";
```

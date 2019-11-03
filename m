From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 03 Nov 2019 21:16:48 +0000
Message-ID: <43795.c549179516@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-549179516
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates:

* > * set up CI tracking of nixpkgs `master` so that development is easy

  This is done now. With the help of @cdepillabout (making dependencies on `systemd` optional: #71560, #71563, #71575, #71577) and some more PRs I made around NixCon (#72301, #72058, #72019, #71480, #72057 -- reviewed by @worldofpeace :+1:), I got the first [green build](https://buildkite.com/nh2/static-haskell-nix/builds/144) against nixpkgs master on the backer-sponsored build machine.

  Buildkite will show them as `Scheduled Build` (to distinguish them from the builds in which I pin the nixpkgs version).

  These builds will run daily so I can notice changes in `master` that break static builds early.
* @domenkozar helped me with HerculesCI builds, so you can now [easily see](https://hercules-ci.com/github/nh2/static-haskell-nix/jobs/117) the 100s of static Stackage executables built by CI.
* With help of @Ericson2314 I found that the issue that makes some things ugly in static-haskell-nix [#61682 Cannot override zlib with .extend overlay](https://github.com/NixOS/nixpkgs/issues/61682) was introduced by #34332 ([details](https://github.com/NixOS/nixpkgs/issues/61682#issuecomment-546705810)), and that we can likely fix it by reverting that.
* Further improvements due to the above fixes:
  * SDL based executables finally build. They don't necessarily run well yet: `sdl2-image-example` pops up an image but then dies with:
    ```
    sdl2-image-example: SDLCallFailed {sdlExceptionCaller = "SDL.Video.createRenderer", sdlFunction = "SDL_CreateRenderer", sdlExceptionError = "Couldn't find matching render driver"}
    ```
  *  I could [reduce](https://github.com/nh2/static-haskell-nix/pull/61) the number of excluded Stackage executables from 31 to 20.
  * You can [likely now build static GTK programs](https://github.com/nh2/static-haskell-nix/issues/50) with @cdepillabout's changes.

Note the fixes to SDL and `libjpeg-turbo` I just PRd (#72736, #72735) will temporarily make one of the master-tracking CI targets red -- that is expected and will disapear when they are merged.

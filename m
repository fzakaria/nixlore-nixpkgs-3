From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Mon, 16 Jul 2018 19:57:54 +0000
Message-ID: <43559.c405362617@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-405362617
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer, @peti: yes it dropps the `$out/lib`. Having `$out/lib` means that for any haskell dependency it’s `$out/lib` folder will be added to `NIX_LDFLAGS`. This nix feature makes sense when there are `libXXX.ext` or similar libs in that folder and as such linking with `-lXXX` does automatically the right thing.

For Haskell libraries however that makes little sense. First of all there aren’t even any libraries on that directory to beging with. They are in a `ghc...` subdirecotry. Also when linking Haskell libraries you usually use tools that inspect and extract the proper library paths from the package db. Those tools will inject the correct `-L` and `-l` flags. Thus when linking Haskell libs you end up with an almost duplicate set of library search paths, half of which are useless.

Please also refer to the previous discussion here between @domenkozar and me.

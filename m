From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cabal: enable multi-threaded builds with GHC 7.8.x or later"
Date: Wed, 14 Dec 2016 21:06:17 +0000
Message-ID: <4554.c267156607@nixpkgs.nixlore.dev>
In-Reply-To: <4554@nixpkgs.nixlore.dev>
References: <4554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4554#issuecomment-267156607
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up going with something like this to enable parallel builds in one of my large projects:

```nix
let projectEnv = (haskellPackages.callPackage ./haskell-project.nix { }).env;
in
stdenv.mkDerivation rec {
  name = "project-${version}";
  version = "3.0";
  src = ./.;
  makeFlags = "PREFIX=$(out)";
  buildPhase = ''
    ${projectEnv.shellHook}

    make -j$NIX_BUILD_CORES
  '';
  buildInputs = projectEnv.nativeBuildInputs;
}
```

hacky, but works.

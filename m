From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell project with freeglut gives error
Date: Thu, 27 Sep 2018 15:16:56 +0000
Message-ID: <47415.c425132406@nixpkgs.nixlore.dev>
In-Reply-To: <47415@nixpkgs.nixlore.dev>
References: <47415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47415#issuecomment-425132406
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a MWE, consider the following:

Make sure you have cabal and stack installed. Then follow these commands:

    $ mkdir tempgloss
    $ cd tempgloss

Create two files with these contents:


    $ cat Main.hs 
    import Graphics.Gloss
    main = display (InWindow "Nice Window" (200, 200) (10, 10)) white (Circle 80)
    
    $ cat stack.yaml 
    resolver: lts-12.10
    nix:
      enable: true
      packages: [libGL libGLU freeglut]


Now execute:

    $ cabal init --is-executable -n --main-is=Main.hs -d gloss -d base -l MIT
    [...]
    $ stack build
    [...]
    $ stack exec tempgloss

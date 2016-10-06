From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idrisPackages.optparse: init at 2016-06-18 [wip]
Date: Thu, 06 Oct 2016 17:55:46 +0000
Message-ID: <19018.c252039577@nixpkgs.nixlore.dev>
In-Reply-To: <19018@nixpkgs.nixlore.dev>
References: <19018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19018#issuecomment-252039577
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, after changing the `buildPhase` to
``` nix
  buildPhase = ''
    ${idris}/bin/idris --build *.ipkg -p bifunctors
  '';
```
I get
```
Not all command line options can be used to override package options.

The only changeable options are:
    --log <lvl>, --total, --warnpartial, --warnreach
    --ibcsubdir <path>, -i --idrispath <path>
    --logging-categories <cats>

The options need removing are:
     Pkg "bifunctors" 
```

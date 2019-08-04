From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: use static config for data files
Date: Sun, 04 Aug 2019 16:17:10 +0000
Message-ID: <65494.c518016482@nixpkgs.nixlore.dev>
In-Reply-To: <65494@nixpkgs.nixlore.dev>
References: <65494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65494#issuecomment-518016482
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi @virusdave.
> > Would or is `DATADIR` not being set causing issues on linux?
> 
> Not sure. I can don't have a linux box, but i can re-read the code tonight perhaps. The program has a hardcoded set of absolute and relative paths to look for its data files. On OSX, these are "normal" locations you'd expect installed programs to live, not the nix store. The relative paths in the list are based on where the CWD was when the program was executed, not where the program actually lives on the FS.
> 
> > > This allows the game to be executed from anywhere, not just from the package /bin
> > 
> > 
> > Does that mean the program looks for datafiles relative to where it was executed?
> 
> Yes, relative to the CWD when it was executed (not where the binary itself lives, which would have also solved the problem).

So I guess it would be okay to do this for linux also?

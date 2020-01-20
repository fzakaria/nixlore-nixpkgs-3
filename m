From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 20 Jan 2020 22:22:42 +0000
Message-ID: <76653.c576447674@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-576447674
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you definitely have the haskell package `ieee` installed? This is the error you get when you don't have that installed. (For instance I have a global `
> 
> ```
> (haskellPackages.ghcWithHoogle
>     (haskellPackages: with haskellPackages; [
>       ...
>       ieee
>     ]))
> ```
> 
> installed (only ieee out of these should be necessary)

I guess I'm trying out the "out of the box" experience.  I have no GHC or Agda configuration.

Oh, actually, I did have a `ghc` in my $PATH, which I really shouldn't if I'm going for the out-of-the-box experience.  When I remove that as well, I also get this error:

```
$ agda -l standard-library --include-path=. -c ./hello-world.agda
Calling: ghc -O -o /home/chkno/hello-world-agda/hello-world -Werror -i/home/chkno/hello-world-agda -main-is MAlonzo.Code.QhelloZ45Zworld /home/chkno/hello-world-agda/MAlonzo/Code/QhelloZ45Zworld.hs --make -fwarn-incomplete-patterns -fno-warn-overlapping-patterns
ghc: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
```
, which is a hint that the agda-builder needs to depend on ghc.

Oh, Agda recently added a `--with-complier` flag that allows one to specify the ghc to use rather than using `ghc` from $PATH: agda/agda#3840 (yay!).  But it's not yet available in a released version of Agda (boo!).  If I [pull in that flag](https://github.com/chkno/nixpkgs/commit/b45174c3a0c13825b74f1e6c4e149a259578f695) and use it to [depend on ghc explicitly](https://github.com/chkno/nixpkgs/commit/2c1870df89dfe168074c4809fc269fd11cf4a587), then I get an `agda` that works without needing the user to have ghc-with-ieee in their $PATH.  This allows me to successfully compile and run hello-world (yay!):

```
$ agda -l standard-library --include-path=. -c hello-world.agda
...
$ ./hello-world
Hello, World!
```

If this makes sense, [pull?](https://github.com/alexarice/nixpkgs/pull/1)

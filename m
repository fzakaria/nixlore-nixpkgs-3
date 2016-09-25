From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stack_1_2_0 fails to build on OSX
Date: Sun, 25 Sep 2016 02:44:13 +0000
Message-ID: <18942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18942
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to build `stack v1.2.0` from `nixpkgs/master` results in the following error.
```
Building stack-1.2.0...
Preprocessing library stack-1.2.0...
[ 1 of 96] Compiling Text.PrettyPrint.Leijen.Extended ( src/Text/PrettyPrint/Leijen/Extended.hs, dist/build/Text/PrettyPrint/Leijen/Extended.o )
[ 2 of 96] Compiling Stack.Ghci.Script ( src/Stack/Ghci/Script.hs, dist/build/Stack/Ghci/Script.o )
[ 3 of 96] Compiling Stack.FileWatch  ( src/Stack/FileWatch.hs, dist/build/Stack/FileWatch.o )
[ 4 of 96] Compiling System.Process.PagerEditor ( src/System/Process/PagerEditor.hs, dist/build/System/Process/PagerEditor.o )
[ 5 of 96] Compiling System.Process.Log ( src/System/Process/Log.hs, dist/build/System/Process/Log.o )
[ 6 of 96] Compiling Paths_stack      ( dist/build/autogen/Paths_stack.hs, dist/build/Paths_stack.o )
[ 7 of 96] Compiling Path.Find        ( src/Path/Find.hs, dist/build/Path/Find.o )
[ 8 of 96] Compiling Path.Extra       ( src/Path/Extra.hs, dist/build/Path/Extra.o )
[ 9 of 96] Compiling System.Process.Read ( src/System/Process/Read.hs, dist/build/System/Process/Read.o )
[10 of 96] Compiling System.Process.Run ( src/System/Process/Run.hs, dist/build/System/Process/Run.o )
[11 of 96] Compiling Options.Applicative.Complicated ( src/Options/Applicative/Complicated.hs, dist/build/Options/Applicative/Complicated.o )

src/Options/Applicative/Complicated.hs:145:31: error:
    • Couldn't match expected type ‘(t, t1, t2)’
                  with actual type ‘([String], String -> Maybe (ParserInfo a))’
    • In the expression: mkCommand m
      In a pattern binding: (groupName, cmds, subs) = mkCommand m
      In an equation for ‘hsubparser'’:
          hsubparser' m
            = mkParser d g rdr
            where
                Mod _ d g = metavar "COMMAND|FILE" `mappend` m
                (groupName, cmds, subs) = mkCommand m
                rdr = CmdReader groupName cmds (fmap add_helper . subs)
                add_helper pinfo
                  = pinfo {infoParser = infoParser pinfo <**> helpOption}
    • Relevant bindings include
        groupName :: t
          (bound at src/Options/Applicative/Complicated.hs:145:6)
        cmds :: t1 (bound at src/Options/Applicative/Complicated.hs:145:17)
        subs :: t2 (bound at src/Options/Applicative/Complicated.hs:145:23)
        m :: Mod CommandFields a
          (bound at src/Options/Applicative/Complicated.hs:142:13)
        hsubparser' :: Mod CommandFields a -> Parser a
          (bound at src/Options/Applicative/Complicated.hs:142:1)

src/Options/Applicative/Complicated.hs:146:11: error:
    • Couldn't match expected type ‘(a1 -> f0 (ParserInfo a2)) -> t’
                  with actual type ‘OptReader a0’
    • The function ‘CmdReader’ is applied to three arguments,
      but its type ‘[String]
                    -> (String -> Maybe (ParserInfo a0)) -> OptReader a0’
      has only two
      In the expression:
        CmdReader groupName cmds (fmap add_helper . subs)
      In an equation for ‘rdr’:
          rdr = CmdReader groupName cmds (fmap add_helper . subs)
    • Relevant bindings include
        rdr :: t (bound at src/Options/Applicative/Complicated.hs:146:5)
builder for ‘/nix/store/vc08sacfgc4nrpcbgdpg5rawdiq28ib6-stack-1.2.0.drv’ failed with exit code 1
error: build of ‘/nix/store/vc08sacfgc4nrpcbgdpg5rawdiq28ib6-stack-1.2.0.drv’ failed
```
### Steps to reproduce
``` bash
$ git clone https://github.com/nixos/nixpkgs
$ cd nixpkgs
$ nix-env -f . -iA haskellPackages.stack_1_2_0
```
## Technical details
- System: OS X 10.11.6 (darwin-15.6.0)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: commit: 912e26b

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18942

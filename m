From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tamarin-prover doesn't compile: MonadBaseControl missing
Date: Mon, 07 May 2018 07:22:03 +0000
Message-ID: <40078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40078
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As described and mentioned before: https://github.com/NixOS/nixpkgs/pull/38260#issuecomment-377794154

I get the following error when trying to compile `tamarin-prover` on NixOS and MacOS:

```
Preprocessing executable 'tamarin-prover' for tamarin-prover-1.3.1..
Building executable 'tamarin-prover' for tamarin-prover-1.3.1..
Warning: Enabling workaround for Main module 'Main' listed in 'other-modules'
illegaly!
[ 1 of 18] Compiling Main.Utils       ( src/Main/Utils.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Main/Utils.o )
[ 2 of 18] Compiling Paths_tamarin_prover ( dist/build/tamarin-prover/autogen/Paths_tamarin_prover.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Paths_tamarin_prover.o )
[ 3 of 18] Compiling Main.Console     ( src/Main/Console.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Main/Console.o )
[ 4 of 18] Compiling Main.Environment ( src/Main/Environment.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Main/Environment.o )
[ 5 of 18] Compiling Main.TheoryLoader ( src/Main/TheoryLoader.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Main/TheoryLoader.o )
[ 6 of 18] Compiling Main.Mode.Test   ( src/Main/Mode/Test.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Main/Mode/Test.o )
[ 7 of 18] Compiling Main.Mode.Intruder ( src/Main/Mode/Intruder.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Main/Mode/Intruder.o )
[ 8 of 18] Compiling Main.Mode.Batch  ( src/Main/Mode/Batch.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Main/Mode/Batch.o )
[ 9 of 18] Compiling Test.ParserTests ( src/Test/ParserTests.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Test/ParserTests.o )
[10 of 18] Compiling Web.Instances    ( src/Web/Instances.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Web/Instances.o )
[11 of 18] Compiling Web.Settings     ( src/Web/Settings.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Web/Settings.o )
[12 of 18] Compiling Web.Types        ( src/Web/Types.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Web/Types.o )

src/Web/Types.hs:71:1: warning: [-Wunused-imports]
    The import of ‘Control.Monad’ is redundant
      except perhaps to import instances from ‘Control.Monad’
    To import instances alone, use: import Control.Monad()
   |
71 | import           Control.Monad
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[13 of 18] Compiling Web.Theory       ( src/Web/Theory.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Web/Theory.o )
[14 of 18] Compiling Web.Hamlet       ( src/Web/Hamlet.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Web/Hamlet.o )
[15 of 18] Compiling Web.Handler      ( src/Web/Handler.hs, dist/build/tamarin-prover/tamarin-prover-tmp/Web/Handler.o )

src/Web/Handler.hs:302:20: error:
    Not in scope: type constructor or class ‘MonadBaseControl’
    |
302 | traceExceptions :: MonadBaseControl IO m => String -> m a -> m a
    |                    ^^^^^^^^^^^^^^^^

src/Web/Handler.hs:306:16: error:
    Not in scope: type constructor or class ‘MonadBaseControl’
    |
306 |     handler :: MonadBaseControl IO m => E.SomeException -> m a
    |                ^^^^^^^^^^^^^^^^
builder for '/nix/store/2llqbd6p83b5fjic8wwn8amikhhbjchq-tamarin-prover-1.3.1.drv' failed with exit code 1
error: build of '/nix/store/2llqbd6p83b5fjic8wwn8amikhhbjchq-tamarin-prover-1.3.1.drv' failed
```

Installing the previous version (1.3.0) on 18.04 in the stable-channel works.

Here are the Hydra-Details:
https://hydra.nixos.org/build/73579322 (current failing linux)
https://hydra.nixos.org/build/71166132 (first broken linux)
https://hydra.nixos.org/build/73579350 (current failing darwin)
https://hydra.nixos.org/build/71160143 (first broken darwin)

### Steps to reproduce
`$ nix-env -iA nixpkgs.tamarin-prover`


## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40078

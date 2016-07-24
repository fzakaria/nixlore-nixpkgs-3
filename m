From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fsnotify: build failure on Darwin
Date: Sun, 24 Jul 2016 23:41:17 +0000
Message-ID: <17243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17243
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

fsnotify fails to build on Darwin due to the old `ld: framework not found Cocoa` issue. I'm building it as a dependency of `stack` with `haskell.packages.ghc801`.

```
Building fsnotify-0.2.1...
Preprocessing library fsnotify-0.2.1...
[1 of 7] Compiling System.FSNotify.Path ( src/System/FSNotify/Path.hs, dist/build/System/FSNotify/Path.o )

src/System/FSNotify/Path.hs:17:1: warning: [-Wunused-imports]
    The import of ‘Control.Applicative’ is redundant
      except perhaps to import instances from ‘Control.Applicative’
    To import instances alone, use: import Control.Applicative()
[2 of 7] Compiling System.FSNotify.Types ( src/System/FSNotify/Types.hs, dist/build/System/FSNotify/Types.o )
[3 of 7] Compiling System.FSNotify.Listener ( src/System/FSNotify/Listener.hs, dist/build/System/FSNotify/Listener.o )
[4 of 7] Compiling System.FSNotify.OSX ( src/System/FSNotify/OSX.hs, dist/build/System/FSNotify/OSX.o )

src/System/FSNotify/OSX.hs:30:34: warning: [-Wunused-top-binds]
    Defined but not used: data constructor ‘Recursive’
[5 of 7] Compiling System.FSNotify.Polling ( src/System/FSNotify/Polling.hs, dist/build/System/FSNotify/Polling.o )

src/System/FSNotify/Polling.hs:14:1: warning: [-Wunused-imports]
    The import of ‘Control.Applicative’ is redundant
      except perhaps to import instances from ‘Control.Applicative’
    To import instances alone, use: import Control.Applicative()
[6 of 7] Compiling System.FSNotify  ( src/System/FSNotify.hs, dist/build/System/FSNotify.o )

src/System/FSNotify.hs:67:1: warning: [-Wunused-imports]
    The import of ‘Control.Applicative’ is redundant
      except perhaps to import instances from ‘Control.Applicative’
    To import instances alone, use: import Control.Applicative()
[7 of 7] Compiling System.FSNotify.Devel ( src/System/FSNotify/Devel.hs, dist/build/System/FSNotify/Devel.o )

src/System/FSNotify/Devel.hs:52:1: warning: [-Wredundant-constraints]
    • Redundant constraint: Monad m
    • In the type signature for:
           doAllEvents :: Monad m => (FilePath -> m ()) -> Event -> m ()
ld: framework not found Cocoa
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
`cc' failed in phase `Linker'. (Exit code: 1)
builder for ‘/nix/store/qa2bprbxav2h2szrqynx3s3sp6xj9645-fsnotify-0.2.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/9x3inywzarlnwyajd9zlxwchsfq1xd7s-stack-1.1.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6k20qv6hr4aqnkq322qzabx21skd2c5s-stack-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6k20qv6hr4aqnkq322qzabx21skd2c5s-stack-env.drv’ failed
```
## Technical details
- System: OS X 10.11.6
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: master rev `ac93e9f2c8bbdee7b3c88d8eb358fe4f81fb578a`

See also https://github.com/NixOS/nixpkgs/pull/10605

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17243

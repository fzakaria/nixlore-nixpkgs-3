From: "MichaelXavier" <MichaelXavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Wed, 10 Apr 2019 15:50:16 +0000
Message-ID: <55848.c481748231@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-481748231
X-GitHub-Login: MichaelXavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a workaround for this today? I don't fully follow what's going on here but I've recently started converting a project I have to nix and it appears to get stuck on installing `formattable-0.1.1`

```
Preprocessing library for formattable-0.1.1..
Building library for formattable-0.1.1..
[1 of 3] Compiling Formattable.NumFormat ( src/Formattable/NumFormat.hs, dist/build/Formattable/NumFormat.o )

src/Formattable/NumFormat.hs:55:1: warning: [-Wunused-imports]
    The import of ‘Control.Applicative’ is redundant
      except perhaps to import instances from ‘Control.Applicative’
    To import instances alone, use: import Control.Applicative()
   |
55 | import           Control.Applicative
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Formattable/NumFormat.hs:59:1: warning: [-Wunused-imports]
    The import of ‘Data.Monoid’ is redundant
      except perhaps to import instances from ‘Data.Monoid’
    To import instances alone, use: import Data.Monoid()
   |
59 | import           Data.Monoid
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[2 of 3] Compiling Formattable      ( src/Formattable.hs, dist/build/Formattable.o )

src/Formattable.hs:32:1: warning: [-Wunused-imports]
    The import of ‘Data.Time’ is redundant
      except perhaps to import instances from ‘Data.Time’
    To import instances alone, use: import Data.Time()
   |
32 | import           Data.Time
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^
[3 of 3] Compiling Formattable.TimeDiff ( src/Formattable/TimeDiff.hs, dist/build/Formattable/TimeDiff.o )

src/Formattable/TimeDiff.hs:19:1: warning: [-Wunused-imports]
    The import of ‘Data.Monoid’ is redundant
      except perhaps to import instances from ‘Data.Monoid’
    To import instances alone, use: import Data.Monoid()
   |
19 | import           Data.Monoid
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ld: warning: /nix/store/spx9xz1jv3yhmqw8y3agki1fvdr2x2fv-libiconv-osx-10.11.6/lib/libiconv.dylib, ignoring unexpected dylib file
ghc: panic! (the 'impossible' happened)
  (GHC version 8.6.3 for x86_64-apple-darwin):
        Data.Binary.Get.runGet at position 8: Invalid magic number "INPUT(-l"
CallStack (from HasCallStack):
  error, called at libraries/binary/src/Data/Binary/Get.hs:351:5 in binary-0.8.6.0:Data.Binary.Get
```

This is using nixpkgs `19.03-beta`

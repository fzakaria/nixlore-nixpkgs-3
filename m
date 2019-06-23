From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install can't find ar
Date: Sun, 23 Jun 2019 11:35:16 +0000
Message-ID: <55995.c504743332@nixpkgs.nixlore.dev>
In-Reply-To: <55995@nixpkgs.nixlore.dev>
References: <55995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55995#issuecomment-504743332
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just ran into this error:

```
Loading cabal v2-repl app ...
Resolving dependencies...
Build profile: -w ghc-8.6.3 -O1
In order, the following will be built (use -v for more details):
 - split-0.2.3.3 (lib) (requires download & build)
 - utf8-string-1.0.1.1 (lib:utf8-string) (requires download & build)
 - string-conversions-0.4.0.1 (lib) (requires download & build)
 - niobiumcoconut-0.1.0.0 (exe:app) (first run)
Downloading  split-0.2.3.3
Downloaded   split-0.2.3.3
Downloading  utf8-string-1.0.1.1
Starting     split-0.2.3.3 (lib)
Building     split-0.2.3.3 (lib)
Downloaded   utf8-string-1.0.1.1
Downloading  string-conversions-0.4.0.1
Starting     utf8-string-1.0.1.1 (all, legacy fallback)
Building     utf8-string-1.0.1.1 (all, legacy fallback)
Downloaded   string-conversions-0.4.0.1

Failed to build split-0.2.3.3.
Build log (
/home/chris/.cabal/logs/ghc-8.6.3/split-0.2.3.3-54503dcc4a22b92dd63f5943f28c98238757ac8e59e0ecdb9e993b8a4c8ff567.log
):
Configuring library for split-0.2.3.3..
Preprocessing library for split-0.2.3.3..
Building library for split-0.2.3.3..
[1 of 2] Compiling Data.List.Split.Internals ( src/Data/List/Split/Internals.hs, dist/build/Data/List/Split/Internals.o )
[2 of 2] Compiling Data.List.Split  ( src/Data/List/Split.hs, dist/build/Data/List/Split.o )
cabal: The program 'ar' is required but it could not be found.


Failed to build utf8-string-1.0.1.1.
Build log (
/home/chris/.cabal/logs/ghc-8.6.3/utf8-string-1.0.1.1-16682a11f7e38fa4563b198e014b20fbc7e4c60dd5cd0ece6709ec5d27952a81.log
):
Configuring utf8-string-1.0.1.1...
Preprocessing library for utf8-string-1.0.1.1..
Building library for utf8-string-1.0.1.1..
[1 of 5] Compiling Codec.Binary.UTF8.String ( Codec/Binary/UTF8/String.hs, dist/build/Codec/Binary/UTF8/String.o )
[2 of 5] Compiling Codec.Binary.UTF8.Generic ( Codec/Binary/UTF8/Generic.hs, dist/build/Codec/Binary/UTF8/Generic.o )
[3 of 5] Compiling Data.ByteString.Lazy.UTF8 ( Data/ByteString/Lazy/UTF8.hs, dist/build/Data/ByteString/Lazy/UTF8.o )
cabal: Failed to build split-0.2.3.3 (which is required by exe:app from
[4 of 5] Compiling Data.ByteString.UTF8 ( Data/ByteString/UTF8.hs, dist/build/Data/ByteString/UTF8.o )
niobiumcoconut-0.1.0.0). See the build log above for details.
[5 of 5] Compiling Data.String.UTF8 ( Data/String/UTF8.hs, dist/build/Data/String/UTF8.o )
Failed to build utf8-string-1.0.1.1 (which is required by exe:app from
cabal: The program 'ar' is required but it could not be found.
niobiumcoconut-0.1.0.0). See the build log above for details.


Command "cabal v2-repl app" exited unexpectedly
```

---

**Edit: Whoops I forgot I wasn't in the nix-shell... That might explain your issue as well @xaverdh ?**

From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hoogle itself cannot be built using `ghcWithHoogle`
Date: Thu, 10 Dec 2020 04:34:50 +0000
Message-ID: <41279.c742233252@nixpkgs.nixlore.dev>
In-Reply-To: <41279@nixpkgs.nixlore.dev>
References: <41279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41279#issuecomment-742233252
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails:
```ShellSession
$ nix-build -E "(import <nixpkgs> {}).pkgs.haskell.packages.ghc8102.ghcWithHoogle (p: [ p.hoogle ])"
nix log /nix/store/vpj9rilszq2w55cq206mp3782hj1wka1-hoogle-local-0.1.drv
warning: unknown setting 'extra-sandbox-paths'
warning: --- SQLiteError ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
executing SQLite statement 'delete from NARs where ((present = 0 and timestamp < ?) or (present = 1 and timestamp < ?))': attempt to write a readonly database (in '/home/ryantm/.cache/nix/binary-cache-v6.sqlite')
importing builtin packages
importing other packages
building hoogle database
Starting generate
[12/150] attoparsec... 0.06s
[18/150] basement... 0.19s
[38/150] cryptonite... 0.13s
[58/150] ghc... 2.43s
[68/150] CHANGES... hoogle: hseToItem failed, Add mode = embed support
CallStack (from HasCallStack):
  error, called at src/Input/Haddock.hs:89:47 in hoogle-5.0.18-1aqpkT3fhSiBxFNWhFULI4:Input.Haddock
```

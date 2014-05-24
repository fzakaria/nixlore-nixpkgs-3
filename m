From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Executables built by GHC 7.8.2 need to have DYLD_LIBRARY_PATH set in a wrapper
Date: Sat, 24 May 2014 16:36:10 +0000
Message-ID: <2488.c44092530@nixpkgs.nixlore.dev>
In-Reply-To: <2488@nixpkgs.nixlore.dev>
References: <2488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2488#issuecomment-44092530
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti No, that did not work.  I just saw this failure today trying to run `pandoc` from the command-line:

```
Exception: dyld: Library not loaded: @rpath/libHSpandoc-1.12.4.2-ghc7.8.2.dylib
  Referenced from: /nix/store/plxmy5knqxs3vvh8hr2j8i570hsnmvxq-haskell-pandoc-ghc7.8.2-1.12.4.2-shared/bin/pandoc
  Reason: image not found
```

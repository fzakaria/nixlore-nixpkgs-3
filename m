From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker errors in haskell.packages.ghc7103.generic-deriving
Date: Tue, 26 Jul 2016 20:12:37 +0000
Message-ID: <15916.c235390025@nixpkgs.nixlore.dev>
In-Reply-To: <15916@nixpkgs.nixlore.dev>
References: <15916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15916#issuecomment-235390025
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in #17176, my impression is that the package fails to build because the author of generic-deriving - or actually, @RyanGlScott - started naming one file Pre4'9.hs and the quote is possibly tripping up some tools down the line...

You can see this in the output:

```
/nix/store/84x0vldsif3v7i7c6i2ckfzp4jyg9bq9-binutils-2.26/bin/ld: cannot find _o_split/Pre4
```

it is cut at the quote

```
collect2: error: ld returned 1 exit status
'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9'9
```

and all the `'9` accumulate down there...

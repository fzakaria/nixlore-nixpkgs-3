From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: builder doesn't stop if there are missing extra libraries
Date: Mon, 11 Aug 2014 00:35:12 +0000
Message-ID: <3532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3532
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take any package depending on a C library such as `hmatrix-gsl`. Don't put anything in `extraLibraries`.

We'll be told 

```
Setup: Missing dependency on a foreign library:
* Missing C library: gsl
This problem can usually be solved by installing the system package that
provides this library (you may need the "-dev" version). If the library is
already installed but in a non-standard location then you can use the flags
--extra-include-dirs= and --extra-lib-dirs= to specify where it is.
```

but the build will often succeed (!!!) and breakage will only happen once other packages try to compile against this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3532

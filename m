From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl aspell package
Date: Sun, 11 Oct 2015 22:41:49 +0000
Message-ID: <10335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10335
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My nix-foo wasn't strong enough to get this package building.
This is where I got to in perl-packages. It can build the module, however fails on a handful of tests because aspell can't find the en_US dictionary, I think because of #1000
It would be handy if someone who's a little more knowledgeable about this could take a look.

```
  TextAspell = buildPerlPackage rec {
    name = "Text-Aspell-0.09";
    src = fetchurl {
      url = "mirror://cpan/authors/id/H/HA/HANK/${name}.tar.gz";
      sha256 = "0r9g31rd55934mp6n45b96g934ck4qns8x9i7qckn9wfy44k5sib";
    };
    buildInputs = [ pkgs.aspellDicts.en ];
    propagatedBuildInputs = [ pkgs.aspell ];
    NIX_CFLAGS_COMPILE = "-I${pkgs.aspell}/include";
    NIX_CFLAGS_LINK = "-L${pkgs.aspell}/lib -laspell";
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10335

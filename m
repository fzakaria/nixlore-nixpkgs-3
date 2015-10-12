From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generate more idiomatic code from nix-generate-from-cpan
Date: Mon, 12 Oct 2015 19:55:38 +0000
Message-ID: <10361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10361
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be commonplace in perl-packages to use `${name}` in the source url. nix-generate-from-cpan generates this code:

```
  CryptX = buildPerlModule {
    name = "CryptX-0.025";
    src = fetchurl {
      url = mirror://cpan/authors/id/M/MI/MIK/CryptX-0.025.tar.gz;
      sha256 = "f8b7e3ec1713c8dfe3eef9d114f45f223b97e2340f81a20589b5605fa49cfe38";
    };
    buildInputs = [ JSON ];
    propagatedBuildInputs = [ JSON ];
    meta = {
      description = "Crypto toolkit";
      license = "perl";
    };
  };
```

But better would be to generate:

```
  CryptX = buildPerlModule rec {
    name = "CryptX-0.025";
    src = fetchurl {
      url = "mirror://cpan/authors/id/M/MI/MIK/${name}.tar.gz";
      sha256 = "f8b7e3ec1713c8dfe3eef9d114f45f223b97e2340f81a20589b5605fa49cfe38";
    };
    buildInputs = [ JSON ];
    propagatedBuildInputs = [ JSON ];
    meta = {
      description = "Crypto toolkit";
      license = "perl";
    };
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10361

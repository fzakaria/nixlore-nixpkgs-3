From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-generate-from-cpan generates duplicate buildInputs
Date: Tue, 13 Oct 2015 12:13:29 +0000
Message-ID: <10373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10373
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`JSON` is a member of both `buildInputs` and `propagatedBuildInputs`. 
`buildInputs` shouldn't contain any elements of `propagatedBuildInputs`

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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10373

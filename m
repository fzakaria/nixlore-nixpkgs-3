From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage installs cdylib to /bin
Date: Sat, 26 May 2018 01:28:06 +0000
Message-ID: <41090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41090
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I build a `cdylib`, for example, the following random package:

```nix
{ rustPlatform, fetchFromGitHub }:

rustPlatform.buildRustPackage rec {
  name = "foo";

  src = fetchFromGitHub {
    owner = "mhelmetag";
    repo = "levenshtein";
    rev = "7a2e90e11833645ea3d9e939dcd907896da8b49c";
    sha256 = "0jb4qrz08bda1zl26zsigx86qs4aaqysgds63bd3chjsd2hv2x4y";
  };

  cargoSha256 = "1fs0a7sxv4clsq0jr9lm8ld3v7l8mbdwswq7dspx5xinbryg15xc";
}
```

it produces a directory tree like this one:

```
result
└── bin
   └── liblevenshtein.so
```

The library is installed to `$out/bin` instead of `$out/lib`.

cc @P-E-Meunier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41090

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Importing multiple versions of python using new syntax
Date: Tue, 23 Jan 2018 16:32:58 +0000
Message-ID: <34165.c359848941@nixpkgs.nixlore.dev>
In-Reply-To: <34165@nixpkgs.nixlore.dev>
References: <34165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34165#issuecomment-359848941
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do you want to install this? NixOS `configuration.nix` or `nix-env -i`? Or do you want this working with `nix-shell` or `nix run`?

In case of `configuration.nix` you can simply add each line to `environment.systemPackages`. With `nix-env` you could install each line separate. If, however, you would want to `nix-env -i` a file like this, you could put the derivations in a list:
```nix
with import <nixpkgs> {};

[
    (python36.withPackages (ps: with ps; [ numpy toolz ]))
    (python27.withPackages (ps: with ps; [ setuptools ]))
]
```
Often people put them together in a dedicated derivation (using `stdenv.mkDerivation`), although when taking this direction `buildEnv` is preferred:
```nix
with import <nixpkgs> {};

buildEnv {
    name = "pythons";
    paths = [
        (python36.withPackages (ps: with ps; [ numpy toolz ]))
        (python27.withPackages (ps: with ps; [ setuptools ]))
   ];
}
```

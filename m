From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patsy: init at 0.3.0
Date: Fri, 10 Jul 2015 18:16:53 +0000
Message-ID: <8635.c120484598@nixpkgs.nixlore.dev>
In-Reply-To: <8635@nixpkgs.nixlore.dev>
References: <8635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8635#issuecomment-120484598
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works with existing packages but does not seem to work with a newly created one such as this one.

What I tried before, is to check out the current nixos-version, add the package definition, and run 'nix-env -f . -iA pkgs.python34Packages.multipledispatch' (example with another package). I can see that the package is built. The dependencies were already in my current environment. And it doesn't matter whether the current environment is the main one, or a nix-shell with python installed from which I build and install the package. I just can't import it.

Another thing I tried was:
```
with import <nixpkgs> {};

buildPythonPackage rec {
    name = "multipledispatch-${version}";
    version = "0.4.8";

    src = pkgs.fetchurl {
      url = "https://pypi.python.org/packages/source/m/multipledispatch/${name}.tar.gz";
      md5 = "f0eb0c527cdbe788ca7dcd1511bc49a9";
    };

    meta = {
      homepage = "http://github.com/mrocklin/multipledispatch/";
      description = "A relatively sane approach to multiple dispatch in Python.";
      license = licenses.bsd3;
    };
}
```
and then run `nix-shell`. But again, I cannot import the package.

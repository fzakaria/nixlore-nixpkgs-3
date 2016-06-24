From: "uralbash" <uralbash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxml header files location problem
Date: Fri, 24 Jun 2016 19:43:12 +0000
Message-ID: <11993.c228443066@nixpkgs.nixlore.dev>
In-Reply-To: <11993@nixpkgs.nixlore.dev>
References: <11993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11993#issuecomment-228443066
X-GitHub-Login: uralbash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BernardNotarianni

My `default.nix` for build `lxml` and `grab`:
``` nix
with import <nixpkgs> {}; {
  pyEnv = stdenv.mkDerivation {
    name = "py_libxml2_grab";
    buildInputs = [ stdenv libxml2 libxslt curl ];
    C_INCLUDE_PATH="${libxml2}/include/libxml2:${libxslt}/include/libxslt:${curl}/include/curl";
  };
}
```
Just use `nix-shell .` and then `pip install lxml grab`

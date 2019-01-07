From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.m2crypto: fix build with libressl
Date: Mon, 07 Jan 2019 03:25:34 +0000
Message-ID: <53537.c451811245@nixpkgs.nixlore.dev>
In-Reply-To: <53537@nixpkgs.nixlore.dev>
References: <53537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53537#issuecomment-451811245
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test with `crda` and a local nixpkgs repo (at `$NIXPKGS`) by doing something like:
```
nix-build -E "with import <nixpkgs> { };                                                      
let
  callPythonPackage = pkgs.newScope python2Packages;
  m2crypto = callPythonPackage $NIXPKGS/pkgs/development/python-modules/m2crypto/default.nix {
    openssl = pkgs.libressl;
  };
in callPackage $NIXPKGS/pkgs/os-specific/linux/crda/default.nix {
  python2Packages = {
    inherit m2crypto;
    python = python2Packages.python;
  };
}"
```
With this patch, it builds successfully locally.

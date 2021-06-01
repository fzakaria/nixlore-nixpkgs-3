From: "Shimuuar" <Shimuuar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds use C-specific flags during Fortran builds
Date: Tue, 01 Jun 2021 08:24:52 +0000
Message-ID: <27218.c851933424@nixpkgs.nixlore.dev>
In-Reply-To: <27218@nixpkgs.nixlore.dev>
References: <27218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27218#issuecomment-851933424
X-GitHub-Login: Shimuuar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A-ha! Yes problem doesn't happen when you call gfortran inside derivation but it does happen when it's called in nix-shell:

```nix
with import (builtins.fetchTarball
  "https://github.com/NixOS/nixpkgs/archive/4c4a45e284cd505976618825eff9b5e44332d0cf.tar.gz") {};
pkgs.mkShell
  { buildInputs = [pkgs.gfortran];
  }
```

```
$ gfortran hello.for 
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: '-Werror=' argument '-Werror=format-security' is not valid for Fortran
```

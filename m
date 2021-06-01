From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds use C-specific flags during Fortran builds
Date: Tue, 01 Jun 2021 00:39:56 +0000
Message-ID: <27218.c851731194@nixpkgs.nixlore.dev>
In-Reply-To: <27218@nixpkgs.nixlore.dev>
References: <27218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27218#issuecomment-851731194
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shimuuar 
I don't see it:
```nix
with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/4c4a45e284cd505976618825eff9b5e44332d0cf.tar.gz") {};
  
runCommandNoCC "fortran-test" {
  buildInputs = [ gfortran ];
  file = writeText "fortran-test.f" "
          program hello
          print *, 'Hello, World!'
          end program hello
  ";
} ''
  gfortran "$file"
  install -Dm555 ./a.out "$out"
''
```

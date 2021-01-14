From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: make package set extensible
Date: Thu, 14 Jan 2021 20:59:35 +0000
Message-ID: <87299.c760472552@nixpkgs.nixlore.dev>
In-Reply-To: <87299@nixpkgs.nixlore.dev>
References: <87299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87299#issuecomment-760472552
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It allows to recursively override or add a dependency in a `perlPackages` set:
```nix
perlPackages.extend (self: super: with self; {
  ModuleBuild = buildPerlPackage {
    pname = "Module-Build";
    version = "0.4229";
    src = fetchurl { ... };
  };
})
```

This can also be done with the `packageOverrides` argument, the same way as in python:
```nix
let
  perl = pkgs.perl.override {
    packageOverrides = self: super: with self; {
      ModuleBuild = buildPerlPackage {
        pname = "Module-Build";
        version = "0.4229";
        src = pkgs.fetchurl {
          url = "mirror://cpan/authors/id/L/LE/LEONT/Module-Build-0.4229.tar.gz";
          sha256 = "H+SRps2pFLAbyOWS+qK1QE6fNZFcoVMi+PKo2PkAjBg=";
        };
      };
    };
  };
in
perl.pkgs.CPAN
```

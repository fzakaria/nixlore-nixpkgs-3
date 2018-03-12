From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.PkgConfig: init at 0.19026
Date: Mon, 12 Mar 2018 16:16:00 +0000
Message-ID: <36859.c372367981@nixpkgs.nixlore.dev>
In-Reply-To: <36859@nixpkgs.nixlore.dev>
References: <36859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36859#issuecomment-372367981
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Perl packages I suggest using the `nix-generate-from-cpan` command. For example, `nix-generate-from-cpan -m limeytexan PkgConfig` gives the package

```nix
  PkgConfig = buildPerlPackage rec {
    name = "PkgConfig-0.19026";
    src = fetchurl {
      url = "mirror://cpan/authors/id/P/PL/PLICEASE/${name}.tar.gz";
      sha256 = "5cb6e934d29dd93e04c2fa779f4b7e51361edaf56957b47a232017a4bb7e922c";
    };
    meta = {
      homepage = https://metacpan.org/pod/PkgConfig;
      description = "Pure-Perl Core-Only replacement for pkg-config";
      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
      maintainers = [ maintainers.limeytexan ];
    };
  };
```

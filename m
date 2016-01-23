From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-generate-from-cpan: large refactor
Date: Sat, 23 Jan 2016 17:59:24 +0000
Message-ID: <10768.c174208733@nixpkgs.nixlore.dev>
In-Reply-To: <10768@nixpkgs.nixlore.dev>
References: <10768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10768#issuecomment-174208733
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt, I've implemented something like what you suggested. The script now generates package expressions where the attribute name is quoted. I use the `self."XYZ"` format only for those attribute names that are Nix keywords. So the `if` package is now generated as
``` nix
{
  "if" = buildPerlPackage rec {
    name = "if-0.0606";
    src = fetchurl {
      url = "mirror://cpan/authors/id/R/RJ/RJBS/${name}.tar.gz";
      sha256 = "63d69282d6c4c9e76370b78d770ca720cea88cfe5ee5b612709240fc6078d50e";
    };
    meta = {
      description = "C<use> a Perl module if a condition holds (also can C<no> a module)";
      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
      maintainers = [ maintainers.rycee ];
    };
  };
}
```
and the CGI package, which depends on if is now generated as
``` nix
{
  "CGI" = buildPerlPackage rec {
    name = "CGI-4.25";
    src = fetchurl {
      url = "mirror://cpan/authors/id/L/LE/LEEJO/${name}.tar.gz";
      sha256 = "efb3e5235ada6a91f97ca2905399a686bedea60f6b525e52f4a147baff4f131a";
    };
    propagatedBuildInputs = [ HTMLParser self."if" ];
    meta = {
      homepage = https://metacpan.org/module/CGI;
      description = "Handle Common Gateway Interface requests and responses";
      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
      maintainers = [ maintainers.rycee ];
    };
  };
}
```

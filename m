From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Perl Package: Spreadsheet::Read{,SXC}
Date: Tue, 12 Sep 2017 08:55:04 +0000
Message-ID: <29265.c328788155@nixpkgs.nixlore.dev>
In-Reply-To: <29265@nixpkgs.nixlore.dev>
References: <29265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29265#issuecomment-328788155
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better use `nix-generate-from-cpan` for Perl packages:
```
$ nix-generate-from-cpan Spreadsheet::Read
…
  SpreadsheetRead = buildPerlPackage rec {
    name = "Spreadsheet-Read-0.74";
    src = fetchurl {
      url = "mirror://cpan/authors/id/H/HM/HMBRAND/${name}.tgz";
      sha256 = "b95e2100a2f30c6b8c8f9b399c55446a7c56d30c37f80748e6a141eb07a4cb80";
    };
    buildInputs = [ TestNoWarnings ];
    propagatedBuildInputs = [ DataPeek ];
    meta = {
      description = "Meta-Wrapper for reading spreadsheet data";
      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
    };
  };
```
Unfortunately, the `Spreadsheet::ReadSXC` package is not having correct meta data so need a bit of tweaking:
```
$ nix-generate-from-cpan Spreadsheet::ReadSXC
…
  SpreadsheetReadSXC = buildPerlPackage rec {
    name = "Spreadsheet-ReadSXC-0.20";
    src = fetchurl {
      url = "mirror://cpan/authors/id/T/TE/TERHECHTE/${name}.tar.gz";
      sha256 = "b2e4dd1c46453b3844be4bc8e069ea688d3882ea7818bf97cb53caa0c2b235b6";
    };
    propagatedBuildInputs = [ ArchiveZip XMLParser ];
    meta = {
      license = stdenv.lib.licenses.unknown;
    };
  };
```
E.g., need `license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];`, the description you wrote, and perhaps `buildInputs = [ TestMore ];`.

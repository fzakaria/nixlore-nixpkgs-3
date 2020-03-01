From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [ZHF] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Sun, 01 Mar 2020 03:05:16 +0000
Message-ID: <81409.c593046663@nixpkgs.nixlore.dev>
In-Reply-To: <81409@nixpkgs.nixlore.dev>
References: <81409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81409#issuecomment-593046663
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing random review.

I was able to successfully build the PR and use the module:

```
> nix-shell -p nixpkgs-review --run "nixpkgs-review pr 81409"
...
[nix-shell:~/.cache/nixpkgs-review/pr-81409-1]$ python3.8
Python 3.8.1 (default, Dec 18 2019, 19:06:26) 
[GCC 9.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from astroquery.simbad import Simbad
Downloading https://hpiers.obspm.fr/iers/bul/bulc/Leap_Second.dat
|==================================================================================| 1.3k/1.3k (100.00%)         0s
>>> result_table = Simbad.query_object("m1")
>>> result_table.pprint(show_unit=True)
MAIN_ID      RA         DEC     RA_PREC DEC_PREC ... COO_ERR_ANGLE COO_QUAL COO_WAVELENGTH     COO_BIBCODE    
          "h:m:s"     "d:m:s"                    ...      deg                                                 
------- ----------- ----------- ------- -------- ... ------------- -------- -------------- -------------------
  M   1 05 34 31.94 +22 00 52.2       6        6 ...             0        C              R 2011A&A...533A..10L
```

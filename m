From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible builds: GZIP timestamps
Date: Mon, 01 Jun 2020 19:37:40 +0000
Message-ID: <86348.c637061829@nixpkgs.nixlore.dev>
In-Reply-To: <86348@nixpkgs.nixlore.dev>
References: <86348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86348#issuecomment-637061829
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding a note here that adding the `GZIP` env var seemed to break `multipath-tools`:
https://hydra.nixos.org/build/120914927

Their `Makefile.inc` file sets the variable `GZIP = gzip -9 -c`, and then uses it in build rules like (for example):
```
foo.gz:
        $(GZIP) foo > foo.gz
```
When setting `GZIP` via an env var set I presume it then treats the make variable as an env var to modify as well. Consequently we get this error:
```
gzip -9 -c mpath_persistent_reserve_in.3 > mpath_persistent_reserve_in.3.gz
gzip: -c: option not valid in GZIP environment variable
Try `gzip --help' for more information.
```
It ends up calling `gzip` with the `GZIP` env var set as `gzip -9 -c`, which is incorrect.  I think this would be best fixed by using a script/alias instead.

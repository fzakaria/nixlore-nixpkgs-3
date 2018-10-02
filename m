From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Tue, 02 Oct 2018 10:49:29 +0000
Message-ID: <38698.c426230150@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-426230150
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API to override postgresqlPackages isn't exposed.

I can make an override for `postgresql`:
```
       pg11 = (import lumiPkgs { }).postgresql11Packages.postgresql.overrideAttrs (super: rec {
         name = "postgresql-${version}";
         version = "11beta4";
         src = pkgs.fetchurl {
           url = "mirror://postgresql/source/v${version}/${name}.tar.bz2";
           sha256 = "0qxlfh1a7bhhamrbs3msk71pny7jxx0c0fs26zlmp7jjn138zqi1";
         };
       });
```
but can't convert it into `postgresql11beta4Packages` - `makePackageSet` isn't exposed. And extensions won't be built against my patched postgresql.

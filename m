From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Tue, 07 Jun 2016 16:16:43 +0000
Message-ID: <16027.c224332782@nixpkgs.nixlore.dev>
In-Reply-To: <16027@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#issuecomment-224332782
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestions:
1. make it possible `geoip = pkgs.geoip.override { geoipDatabase = config.services.geoip-databases.databaseDir; }`
2. fetch&unpack geoip2 dbs too, GeoLite2-Country.mmdb.gz and GeoLite2-City.mmdb.gz. I am using the v2 now in my own update script.
3. maybe package some geoip2 tooling? libmaxminddb, mmdblookup. The former is a better library when you want to create new applications using geoip API. I have a working expression for it:

```
  libmaxminddb = stdenv.mkDerivation rec {
    name = "libmaxminddb-${version}";
    version = "1.2.0";
    src = fetchurl {
      url = "https://github.com/maxmind/libmaxminddb/releases/download/${version}/libmaxminddb-${version}.tar.gz";
      sha256 = "0dxdyw6sxxmpzk2a96qp323r5kdmw7vm6m0l5a8gr52gf7nmks0z";
    };
  };
```

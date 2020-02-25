From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.postgis: 3.0.0 -> 3.0.1
Date: Tue, 25 Feb 2020 08:24:51 +0000
Message-ID: <81001.r363944126@nixpkgs.nixlore.dev>
In-Reply-To: <81001@nixpkgs.nixlore.dev>
References: <81001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81001#pullrequestreview-363944126
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nix-review happy:

```
$ nix-review pr 81001
[…]
https://github.com/NixOS/nixpkgs/pull/81001
1 package built:
postgresqlPackages.postgis

$ nix-shell /home/lsix/.cache/nixpkgs-review/pr-81001/shell.nix
```

Test happy:

```
$ nix-build nixos/tests/postgis.nix
[…]
test script finished in 35.47s
cleaning up
killing master (pid 6)
(0.00 seconds)
/nix/store/iz6j0ra1xiiiparwa21py8yrdzy0y6zp-vm-test-run-postgis
```

I however note that we are late on nearly all recommended dependency versions:

    Best served with PostgreSQL 12.2, GEOS 3.8.0, SFCGAL 1.3.7, GDAL 3.0.4, PROJ 6.3.1, protobuf-c 1.3.3, json-c 0.13.1.

We should have a look there.

Reviewed-by: lsix <lsix@users.noreply.github.com>

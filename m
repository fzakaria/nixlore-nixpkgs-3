From: "dbrock" <dbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Sat, 13 Aug 2016 19:04:16 +0000
Message-ID: <17670.c239636416@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#issuecomment-239636416
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So they actually just released Parity 1.3.0 last night, and the RocksDB issue is now fixed.

Unfortunately, it still does not build in the sandbox, as it still attempts to access github.com (see https://github.com/ethcore/parity/search?utf8=%E2%9C%93&q=github).

```
unpacking source archive /nix/store/r55an1pxd43dlnw5j08qr50618xhbd1y-v1.3.0.tar.gz
source root is parity-1.3.0
Using cargo deps from /nix/store/vkr2f5dls3lbc949fy4ph4qniipf1a2w-parity-1.3.0-fetch
Using indexHash '-ba82b75dd6681d6f'
Using rust registry from /nix/store/2n8czavmwlb7dmvllv6z0dax1lgrl0s3-rustRegistry-2016-08-10-fe018be
warning: custom registry support via the `registry.index` configuration is being removed, this functionality will not work in the future
    Updating git repository `https://github.com/ethcore/rust-ctrlc.git`
warning: spurious network error (2 tries remaining): [12/-1] curl error: Couldn't resolve host 'github.com'

warning: spurious network error (1 tries remaining): [12/-1] curl error: Couldn't resolve host 'github.com'

error: failed to load source for a dependency on `ctrlc`

Caused by:
  Unable to update https://github.com/ethcore/rust-ctrlc.git#f4927770

Caused by:
  failed to fetch into /tmp/nix-build-parity-1.3.0.drv-0/deps/git/db/rust-ctrlc-9a5ce78f777d3f83
```

Does anyone know how to fix this? I tried using

```
  src = fetchurl {
    url = "https://github.com/ethcore/parity/archive/v${version}.tar.gz";
    sha256 = "07n2s29iyjp112shq1mphy1mglb829q3jblk06i6abba234c7dm2";
  };
```

instead of `fetchFromGitHub`, but got the same result.

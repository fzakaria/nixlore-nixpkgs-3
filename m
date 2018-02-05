From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Mon, 05 Feb 2018 11:31:52 +0000
Message-ID: <34387.c363058655@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-363058655
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`find`s non-determinism that depends on file-systems etc. probably is a better explanation than different disk access speeds, might just be the difference between ZFS and btrfs.

I attempted to fix it by telling `make` to rebuild everything. `make` took that as an invitation to run into an endless recursion:

```
make[1]: Entering directory '/nix/store/8ix45r4d97b4d3j0y2ssprnqcywn90fl-sage-8.1/sage-root'
make build/make/Makefile
make[2]: Entering directory '/nix/store/8ix45r4d97b4d3j0y2ssprnqcywn90fl-sage-8.1/sage-root'
make build/make/Makefile

...

make[4906]: Entering directory '/nix/store/8ix45r4d97b4d3j0y2ssprnqcywn90fl-sage-8.1/sage-root'
make build/make/Makefile
make[4906]: fork: Resource temporarily unavailable
make[4906]: *** Deleting file 'Makefile'
make[4906]: Failed to remake makefile 'Makefile'.
make[4906]: fork: Resource temporarily unavailable
make[4906]: Leaving directory '/nix/store/8ix45r4d97b4d3j0y2ssprnqcywn90fl-sage-8.1/sage-root'
make[4905]: *** [Makefile:17: Makefile] Error 2

..

make[1]: Leaving directory '/nix/store/8ix45r4d97b4d3j0y2ssprnqcywn90fl-sage-8.1/sage-root'
make: *** [Makefile:17: Makefile] Error 2
note: keeping build directory '/tmp/nix-build-sage-8.1.drv-16'
builder for '/nix/store/k270pmb5v6jjycrp4hsi4cryxacczqnd-sage-8.1.drv' failed with exit code 2
```

An alternative would be to manually adjust the timestamps -- probably just setting every timestamp to 0 would work. But instead of introducing yet another hack, its probably better to go with the other option.

I replaced the `find` calls with `grep` in https://github.com/timokau/nixpkgs/tree/sage-deterministic. @pbogdan, can you test one more time?

From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenRA package is rather out-of-date
Date: Thu, 19 Oct 2017 13:11:31 +0000
Message-ID: <30581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30581
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I've noticed that the [OpenRA package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/openra/default.nix) provided by this repository is almost a year out of date, the latest OpenRA release is 20171014. I would submit a pull request bumping it but unfortunately I've tried merely bumping the version in this nix file and the version of the modules required by it (and of course the sha256sums) but the build then fails with the error:

```bash
these derivations will be built:
  /nix/store/kqv3yhd82bg23s6ammm85gfkgw80mb2b-openra-20171014.drv
building path(s) ‘/nix/store/lba1ad0x2vqzzq5b6r24mivma8jx0xa7-openra-20171014’
unpacking sources
unpacking source archive /nix/store/v6z7hbwigmmz9w9h9x374xws3a7r10kr-openra-20171014.tar.gz
source root is OpenRA-release-20171014
setting SOURCE_DATE_EPOCH to timestamp 1507980608 of file OpenRA-release-20171014/utility.cmd
patching sources
configuring
no configure script, doing nothing
building
Fetching rix0rrr.BeaconLib from NuGet.
unzip:  cannot find or open rix0rrr.BeaconLib.zip, rix0rrr.BeaconLib.zip.zip or rix0rrr.BeaconLib.zip.ZIP.
make: *** [Makefile:299: cli-dependencies] Error 9
note: keeping build directory ‘/tmp/nix-build-openra-20171014.drv-0’
builder for ‘/nix/store/kqv3yhd82bg23s6ammm85gfkgw80mb2b-openra-20171014.drv’ failed with exit code 2
error: build of ‘/nix/store/kqv3yhd82bg23s6ammm85gfkgw80mb2b-openra-20171014.drv’ failed
```

Great project though, probably the single largest repository for a cross-distribution package manager available. 

Thanks for your time

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30581

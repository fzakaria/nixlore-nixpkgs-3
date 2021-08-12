From: "logantalley" <logantalley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPostgres rPackage error
Date: Thu, 12 Aug 2021 15:48:37 +0000
Message-ID: <46208.c897750969@nixpkgs.nixlore.dev>
In-Reply-To: <46208@nixpkgs.nixlore.dev>
References: <46208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46208#issuecomment-897750969
X-GitHub-Login: logantalley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I am running into the issue that the merge was supposed to fix. I see that it patches 'configure' and then it complains that the MD5 checksum for 'configure' failed.
```
building '/nix/store/qkd83fp2b0jw9ba0d73a6p43wkcncyhl-r-RPostgres-1.2.1.drv'...
unpacking sources
unpacking source archive /nix/store/9wz0mzci8l3yhdb9yrd6hz0hpy7gaqwb-RPostgres_1.2.1.tar.gz
source root is RPostgres
setting SOURCE_DATE_EPOCH to timestamp 1601291402 of file RPostgres/MD5
patching sources
configuring
patching script interpreter paths in configure
configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/xvvgw9sb8wk6d2c0j3ybn7sll67s3s4z-bash-4.4-p23/bin/sh"
building
running tests
installing
* installing *source* package 'RPostgres' ...
file 'configure' has the wrong MD5 checksum
** using staged installation
./configure: line 2: /bin/bash: No such file or directory
Warning in system(cmd) : error in running command
ERROR: configuration failed for package 'RPostgres'
* removing '/nix/store/6xmpxxnl030wqbp0glvvd5ar8gv8zh7f-r-RPostgres-1.2.1/library/RPostgres'
builder for '/nix/store/qkd83fp2b0jw9ba0d73a6p43wkcncyhl-r-RPostgres-1.2.1.drv' failed with exit code 1
error: build of '/nix/store/qkd83fp2b0jw9ba0d73a6p43wkcncyhl-r-RPostgres-1.2.1.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: 17.02.9 -> 17.11.3
Date: Wed, 28 Feb 2018 18:35:15 +0000
Message-ID: <36023.c369337645@nixpkgs.nixlore.dev>
In-Reply-To: <36023@nixpkgs.nixlore.dev>
References: <36023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36023#issuecomment-369337645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36023&attempt_id=fad49094-5c67-4c31-bc32-e3214db39911)

Partial log (click to expand)
```
/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash ../../../../libtool  --tag=CC   --mode=link gcc  -DNUMA_VERSION1_COMPATIBILITY -g -O2 -pthread -ggdb3 -Wall -g -O1 -fno-strict-aliasing -module -avoid-version --export-dynamic  -o job_submit_logging.la -rpath /nix/store/2lhl90fyix291fjx8hypz92agcm6gab4-slurm-17.11.3/lib/slurm job_submit_logging.lo
libtool: link: gcc -shared  -fPIC -DPIC  .libs/job_submit_logging.o    -g -O2 -pthread -ggdb3 -g -O1   -pthread -Wl,-soname -Wl,job_submit_logging.so -o .libs/job_submit_logging.so
libtool: link: ( cd ".libs" && rm -f "job_submit_logging.la" && ln -s "../job_submit_logging.la" "job_submit_logging.la" )
make[5]: Leaving directory '/build/slurm-17.11.3/src/plugins/job_submit/logging'
Making all in lua
make[5]: Entering directory '/build/slurm-17.11.3/src/plugins/job_submit/lua'
/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash ../../../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../../.. -I../../../../slurm  -DDEFAULT_SCRIPT_DIR=\"/etc/slurm\" -I../../../.. -I../../../../src/common -I/nix/store/38dh02v2bk4vdpnwxvrq4sp86r3iy37r-lua-5.2.3/include   -DNUMA_VERSION1_COMPATIBILITY -g -O2 -pthread -ggdb3 -Wall -g -O1 -fno-strict-aliasing -c -o job_submit_lua.lo job_submit_lua.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../../.. -I../../../../slurm -DDEFAULT_SCRIPT_DIR=\"/etc/slurm\" -I../../../.. -I../../../../src/common -I/nix/store/38dh02v2bk4vdpnwxvrq4sp86r3iy37r-lua-5.2.3/include -DNUMA_VERSION1_COMPATIBILITY -g -O2 -pthread -ggdb3 -Wall -g -O1 -fno-strict-aliasing -c job_submit_lua.c  -fPIC -DPIC -o .libs/job_submit_lua.o
building of '/nix/store/21bg85dlhcl43r6z6jzz3bgi515pqzhc-slurm-17.11.3.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/21bg85dlhcl43r6z6jzz3bgi515pqzhc-slurm-17.11.3.drv' failed
```

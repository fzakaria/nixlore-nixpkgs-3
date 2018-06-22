From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: add checkPhase
Date: Fri, 22 Jun 2018 21:15:58 +0000
Message-ID: <42374.c399584357@nixpkgs.nixlore.dev>
In-Reply-To: <42374@nixpkgs.nixlore.dev>
References: <42374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42374#issuecomment-399584357
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar excellent, but I am getting some somewhat expected problems do to some suid issues:

```
running install tests
installcheck flags: -j8 -l8 SHELL=/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash test
sh ./test.sh
Building/Installing Singularity to temporary directory
Reinvoking in a clean shell

################################################################################
Checking environment (script: 01-sanity.sh, testdir: /tmp/stest.kh2LCh)

 + sudo true                                                                                     (retval=1) ERROR
sudo: effective uid is not 0, is /usr/bin/sudo on a file system with the 'nosuid' option set or an NFS file system without root privileges?
Full output in: /tmp/stest.kh2LCh
ERROR: Failed running test: 01-sanity.sh
make: *** [Makefile:832: test] Error 1
builder for '/nix/store/bgfgdji4hz5fp22p0pwp829hrmibd1hv-singularity-2.5.1.drv' failed with exit code 2
```

And output of the tmp directory:

```
brandon@beb82dell0-DevContainer:/tmp/stest.kh2LCh
$ grep "" *    
cmd:sudo true
output:sudo: effective uid is not 0, is /usr/bin/sudo on a file system with the 'nosuid' option set or an NFS file system without root privileges?
pwd:/tmp/nix-build-singularity-2.5.1.drv-0/source/tests
brandon@beb82dell0-DevContainer:/tmp/stest.kh2LCh
```

But, I'm running this in a slightly odd environment (a container that uses sudo from the base OS image), so maybe it works for others on NixOS...

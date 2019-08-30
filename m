From: "tdenniston" <tdenniston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Fri, 30 Aug 2019 13:42:53 +0000
Message-ID: <67187.c526606504@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-526606504
X-GitHub-Login: tdenniston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

So far I've been unable to reproduce your test failures. Here is what I tried (on two EC2 instances):
```
curl https://nixos.org/nix/install > install-nix
sh install-nix  # Had to do this twice, first time segfaulted.
git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs
git fetch origin pull/67187/head:tiledb
git checkout tiledb
nix-build -A tiledb
```

System was Ubuntu 18.04:
```
$ cat /etc/lsb-release
DISTRIB_ID=Ubuntu
DISTRIB_RELEASE=18.04
DISTRIB_CODENAME=bionic
DISTRIB_DESCRIPTION="Ubuntu 18.04.2 LTS"
$ uname -a
Linux ip-172-31-11-24 4.15.0-1045-aws #47-Ubuntu SMP Fri Aug 2 13:50:30 UTC 2019 x86_64 x86_64 x86_64 GNU/Linux
$ lscpu | grep 'Model name'
Model name:          Intel(R) Xeon(R) Platinum 8175M CPU @ 2.50GHz
```
and separately I tried also on an AMD instance (AWS `m5a` type):
```
$ uname -a
Linux ip-172-31-91-93 4.15.0-1044-aws #46-Ubuntu SMP Thu Jul 4 13:38:28 UTC 2019 x86_64 x86_64 x86_64 GNU/Linux
$ lscpu | grep 'Model name'
Model name:          AMD EPYC 7571
```

I also tried locally mounting the build directory via NFS:
```
sudo mount localhost:/home /mnt/nfshome
cd /mnt/nfshome/ubuntu/nixpkgs
nix-build -A tiledb
```

None of the above resulted in the test failures you are seeing. What am I missing?

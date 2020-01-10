From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: fix on darwin; provide gflags
Date: Fri, 10 Jan 2020 21:27:07 +0000
Message-ID: <77451.c573212019@nixpkgs.nixlore.dev>
In-Reply-To: <77451@nixpkgs.nixlore.dev>
References: <77451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77451#issuecomment-573212019
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
```
nix path-info -I nixpkgs=/home/tobim/projects/nixpkgs nixpkgs.glog -Srh
/nix/store/aag9d1y4wcddzzrpfmfp9lcmc7skd7jk-glibc-2.27   	  26.8M
/nix/store/faybw5875yia1sg36sv84gjvfrwn7q8f-gcc-9.2.0-lib	  32.8M
/nix/store/syvsyz2cr5asyycb95imj5yjadq9jdfq-glog-0.4.0   	  33.1M
```
After:
```
nix path-info -I nixpkgs=/home/tobim/projects/nixpkgs nixpkgs.glog -Srh
/nix/store/86ap9r7vjvcy44kskgms1yc1wxdsiq2z-bash-4.4-p23 	  28.1M
/nix/store/8x773iiaazr7p2cr08zzj8jfgm12a6j5-glog-0.4.0   	  35.4M
/nix/store/aag9d1y4wcddzzrpfmfp9lcmc7skd7jk-glibc-2.27   	  26.8M
/nix/store/faybw5875yia1sg36sv84gjvfrwn7q8f-gcc-9.2.0-lib	  32.8M
/nix/store/nhbmdnrmv9l9f96dbpj9hxab0p23bg3r-gflags-2.2.2 	  35.1M
```

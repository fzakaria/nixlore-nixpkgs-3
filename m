From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx: sphinx-1.3.6 test fixup
Date: Thu, 01 Sep 2016 18:02:26 +0000
Message-ID: <18197.c244161337@nixpkgs.nixlore.dev>
In-Reply-To: <18197@nixpkgs.nixlore.dev>
References: <18197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18197#issuecomment-244161337
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I have not tested on NixOS.  testing natively on centos7 (3.10.0-327.28.3.el7.x86_64 ) and ubuntu (stretch/sid 4.4.0-31-generic #50-Ubuntu).   tested in vagrant and docker with centos7:latest. 

for docker, i am testing with:

```
docker pull nand0p/nixpkgs-devel
docker run -ti nand0p/nixpkgs-devel bash
-> nix-build -A pythonPackages.sphinx
-> nix-build -A python3Packages.sphinx
```

i am seeing this `FAIL: test_setup_command.test_build_sphinx_return_nonzero_status` across the board

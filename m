From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsing @args.rsp compiler arguments
Date: Tue, 13 Jun 2017 13:49:54 +0000
Message-ID: <25205.c308121941@nixpkgs.nixlore.dev>
In-Reply-To: <25205@nixpkgs.nixlore.dev>
References: <25205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25205#issuecomment-308121941
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pbogdan@laptop:~/nixpkgs$ source pkgs/build-support/cc-wrapper/utils.sh
pbogdan@laptop:~/nixpkgs$ seq -f argument%.0f 100 > test.rsp
pbogdan@laptop:~/nixpkgs$ time expandResponseParams @test.rsp

real	0m0.124s
user	0m0.122s
sys	0m0.002s
pbogdan@laptop:~/nixpkgs$ time expandResponseParams @ghc_7.rsp

real	1m3.771s
user	1m0.322s
sys	0m3.320s
pbogdan@laptop:~/nixpkgs$ ls -hal test.rsp ghc_7.rsp
-rw-r--r-- 1 pbogdan users  36K Jun 13 13:21 ghc_7.rsp
-rw-r--r-- 1 pbogdan users 1.1K Jun 13 14:45 test.rsp
```

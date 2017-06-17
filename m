From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Speed up parsing @args.rsp compiler arguments
Date: Sat, 17 Jun 2017 15:38:17 +0000
Message-ID: <26554.c309222245@nixpkgs.nixlore.dev>
In-Reply-To: <26554@nixpkgs.nixlore.dev>
References: <26554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26554#issuecomment-309222245
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how many times the wrapper is called, but it's still in almost two orders of magnitude slower than in release-17.03 branch (using the above gist as a test).

rsp branch:

```
$ source pkgs/build-support/cc-wrapper/utils.sh
$ time expandResponseParams @blabla.rsp

real    0m0.848s
user    0m0.834s
sys     0m0.012s
```

release-17.03 branch:

```
$ source pkgs/build-support/cc-wrapper/utils.sh
$ time expandResponseParams @blabla.rsp

real    0m0.019s
user    0m0.018s
sys     0m0.001s
```

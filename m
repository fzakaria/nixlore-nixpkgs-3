From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bayescan: init at 2.1
Date: Fri, 06 Sep 2019 18:41:50 +0000
Message-ID: <68191.c528968993@nixpkgs.nixlore.dev>
In-Reply-To: <68191@nixpkgs.nixlore.dev>
References: <68191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68191#issuecomment-528968993
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get this building on macos (possibly all llvm platforms), you just need to... add another replacement for the `Makefile`:

```
substituteInPlace Makefile --replace "-static" "" \
  --replace "g++" "c++"
```

and provide it with `llvmPackages.openmp`:

```
  buildInputs = stdenv.lib.optional stdenv.cc.isClang llvmPackages.openmp;
```

Given this it builds for me, macos 10.13 & non-nixos linux x86_64.

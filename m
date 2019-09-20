From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use ccache with clang on Linux
Date: Fri, 20 Sep 2019 10:59:02 +0000
Message-ID: <49894.c533507888@nixpkgs.nixlore.dev>
In-Reply-To: <49894@nixpkgs.nixlore.dev>
References: <49894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49894#issuecomment-533507888
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/68896/commits/86f95fd28b9f704d2134e624c3fde72671b1a9a6 (plus previous changes), this should now give a working stdenv with ccached clang as cc:
```
overrideCC stdenv (ccacheWrapper.override { cc = clang; })
```
(edit: I originally used `llvmPackages_X.stdenv`, but that's just another `overrideCC stdenv`, so seemed redundant)

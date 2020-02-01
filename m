From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: 2.085.1 -> 2.090.0
Date: Sat, 01 Feb 2020 07:59:45 +0000
Message-ID: <78995.c581005870@nixpkgs.nixlore.dev>
In-Reply-To: <78995@nixpkgs.nixlore.dev>
References: <78995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78995#issuecomment-581005870
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My plan was to get rid of the bootstrapping version of ldc at some point and just fetch and patchelf the latest ldc binary to bootstrap the build.
> AFAIK there are already features which can not be supported if ldc was build with the bootstrap version and at some point they will not provide any updates to it anymore, so it will stop working.

We could set it up such that you provide a `DMD` into the `dmd` and `ldc` derivations. That could either be a (new derivation) `ldc-0.17` or a binary from a fixed output derivation.

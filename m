From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Mon, 10 Feb 2020 08:13:47 +0000
Message-ID: <73819.c584003914@nixpkgs.nixlore.dev>
In-Reply-To: <73819@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#issuecomment-584003914
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knl @veprbl apparently `glibc` is not an attribute of `stdenv` anymore:
```
nix-repl> pkgs = import <nixpkgs> {}

nix-repl> pkgs.stdenv ? glibc
false
```
So `enableThreading` defaulted to `false` on Linux. Since we now set it to `true` it requires rebuilding the world.

So this is to be expected and I think it's OK to merge.

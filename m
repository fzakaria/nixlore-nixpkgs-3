From: "LBensman" <LBensman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing anything in `pkgs.pkgsMusl` causes hours-long build.
Date: Sun, 01 Mar 2020 20:00:47 +0000
Message-ID: <81137.c593138489@nixpkgs.nixlore.dev>
In-Reply-To: <81137@nixpkgs.nixlore.dev>
References: <81137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81137#issuecomment-593138489
X-GitHub-Login: LBensman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh , well, I don't necessarily mean that _every_ package that hangs of off pkgsMusl should be prebuilt, as I realize that's a lot of resources to generate and host. But I think general MUSL environment that all those packages need in order to build should be prebuilt and available to help avoid prohibitive lengthy builds. IOW, just have those ~80 derivations prebuilt and hosted on cache.nixos.org so that only the package referenced is built against a readily available MUSL build environment. This should be relatively minimal in resource demands.

The only other thing I'd suggest is to add MUSL-clang/llvm to those 80 prebuilt packages since it is likely something that others would often want in their build environment as well.

WDYT?

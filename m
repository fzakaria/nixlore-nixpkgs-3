From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated servant-server, added needle
Date: Wed, 25 Feb 2015 19:32:47 +0000
Message-ID: <5668.c76037484@nixpkgs.nixlore.dev>
In-Reply-To: <5668@nixpkgs.nixlore.dev>
References: <5668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5668#issuecomment-76037484
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix cannot access the `needle` build because it's not registered in `pkgs/top-level/haskell-packages.nix`. Generally speaking, you should probably use those packages from the `haskellngPackages` set, which works fine:
```
$ nix-build '<nixpkgs>' -A haskellngPackages.needle
/nix/store/6km35g9vc51b7bmj3xa9lkhkjyscrxb0-haskell-needle-0.1.0.1
```

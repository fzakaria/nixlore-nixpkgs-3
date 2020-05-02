From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Sat, 02 May 2020 09:48:32 +0000
Message-ID: <84826.c622927739@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-622927739
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the contents of a go2nix deps.nix file, it seems reasonable to me to have a single file with a mapping which all Nixpkgs buildGoPackage / buildGoModule packages use. The mapping keys contain goPackagepath and rev so multiple versions can be allowed. Is this as future optimization possible? Note I am not familiar with Go at all.

Sounds like an excellent idea to me. Guix has this:

https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/golang.scm?id=073c64dc792c79c2a988edae9f4e568d3b09f3b5

Also for crates.io:

https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/crates-io.scm?id=f87fa003617fe990bef4005800a9f40726494b25

There's also https://sum.golang.org/ which can be used to create something similar to [mach-nix](https://discourse.nixos.org/t/mach-nix-create-python-environments-quick-and-easy/6858).

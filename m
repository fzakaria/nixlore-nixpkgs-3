From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jackett is broken: Incorrect Mono Version
Date: Mon, 10 Sep 2018 08:05:44 +0000
Message-ID: <46371.c419824254@nixpkgs.nixlore.dev>
In-Reply-To: <46371@nixpkgs.nixlore.dev>
References: <46371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46371#issuecomment-419824254
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit is still not in the nixos-unstable channel.

If you want a quick fix you can use this overlay: 
```
self: super:
let
  unstable = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/fc2c606a7ac8fb48be4181f777d029bd75c0c58a.tar.gz";
    sha256 = "1sd4587ip0fc05nwbaiiqqfx5ra2iyjdcmrapda4g41m0c9cyd34";
   }) {};
in
{
  jackett = unstable.jackett;
}
```

The URL is master branch pinned on the merge commit

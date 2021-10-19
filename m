From: "winston0410" <winston0410@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Tue, 19 Oct 2021 14:13:19 +0000
Message-ID: <32405.c946767093@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-946767093
X-GitHub-Login: winston0410
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The thing with `defaultPackages` is that it again has the very same problem: You can't remove a single package from it without redefining the whole list. For your use case of having a minimal system it might work well, but for people who just want to remove a single package it doesn't. I think this might be a decent temporary partial solution though and I wouldn't be opposed to a PR.
> 
> Because this is a problem for all `listOf` options though, I'm intending to soon create an RFC to deprecate the `listOf` type completely, while introducing a lot of replacement types with better semantics. I think it might even be possible to even keep the existing `environment.systemPackages` in a fully backwards compatible way while still allowing overriding of anything.

+1 

Would using set a good idea there? And provide a `Null` package so that it can replace the original default package from the set, equals to removing it.

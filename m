From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Sat, 22 Aug 2020 17:11:12 +0000
Message-ID: <32405.c678666565@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-678666565
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing with `defaultPackages` is that it again has the very same problem: You can't remove a single package from it without redefining the whole list. For your use case of having a minimal system it might work well, but for people who just want to remove a single package it doesn't. I think this might be a decent temporary partial solution though and I wouldn't be opposed to a PR.

Because this is a problem for all `listOf` options though, I'm intending to soon create an RFC to deprecate the `listOf` type completely, while introducing a lot of replacement types with better semantics. I think it might even be possible to even keep the existing `environment.systemPackages` in a fully backwards compatible way while still allowing overriding of anything.

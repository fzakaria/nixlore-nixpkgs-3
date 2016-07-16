From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Owncloudclient build is failing on 16.03
Date: Sat, 16 Jul 2016 20:52:47 +0000
Message-ID: <17016.c233150479@nixpkgs.nixlore.dev>
In-Reply-To: <17016@nixpkgs.nixlore.dev>
References: <17016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17016#issuecomment-233150479
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this shows another weakness in Nix build infrastructure. IMHO, how this should work is that such ISO C warnings (which have existed for longer than gcc 5) should be detected and then there should be an automated fall back to a previous version of gcc. 

This way such incompatibilities would _not_ be found by users, but instead by the developers of the up stream project. 

I.e., Nix current model assumes that upstream projects write heavingly perfect code, while in fact a lot of open-source is written by amateurs who don't know any better. 

As such I propose that by default we should have an automated fallback like above enabled. There could be a flag saying "I only want to compile with the latest compiler", but that would be for the geeky paranoid users in the community.

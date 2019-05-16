From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Thu, 16 May 2019 15:44:29 +0000
Message-ID: <61575.c493122122@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-493122122
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So from the GHC quotes this does sound quite fixable?

@Ericson2314 It is possible, but what I'm looking for is a way to get static Linux builds _immediately_ using only as-standard-as-possible approaches without teaching GHC new things. The easiest way to get there is to have `.so` + `.a`. Many projects already benefit from distributing static binaries this way, including `dhall`, `stack` and others.

That is not to say there's no merit in also working on the other approaches, but because these things have users already right now, I'd like to move them to nixpkgs rather sooner than later, because maintaining all the C library overrides to add `.a`s in `static-haskell-nix` is an effort that would go away if we could share those overrides with `pkgsStatic`.

From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeStaticBinaries: add a static glibc when performing a mkDerivation
Date: Fri, 14 Dec 2018 11:06:37 +0000
Message-ID: <51966.c447292976@nixpkgs.nixlore.dev>
In-Reply-To: <51966@nixpkgs.nixlore.dev>
References: <51966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51966#issuecomment-447292976
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, added the check.

Yes, there are a couple of functions in glibc that can't be used statically and require a runtime glibc to be available.  musl is fine but I think that's already adequately handled by `pkgsMusl` — with the check, I think `makeStaticBinaries` should just work on a musl-based stdenv.

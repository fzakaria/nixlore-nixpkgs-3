From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium.nix test failure
Date: Thu, 26 Nov 2015 13:56:45 +0000
Message-ID: <11208.c159921881@nixpkgs.nixlore.dev>
In-Reply-To: <11208@nixpkgs.nixlore.dev>
References: <11208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11208#issuecomment-159921881
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do have some support for caching tarballs, but it has to be used explicitly. I think only bootstrap files are cached.

If upstream file is missing, you won't be able to build the package (build will break). If hydra has built it, then nix will use the binary and not even care about source.

We try to mitigate with mirrors, but not all hosting sites have one.

From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduke32.nix: disable libpng
Date: Mon, 08 Dec 2014 08:40:46 +0000
Message-ID: <5253.c66038021@nixpkgs.nixlore.dev>
In-Reply-To: <5253@nixpkgs.nixlore.dev>
References: <5253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5253#issuecomment-66038021
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I don't understand the situation enough. libpng is not a direct dependency of eduke32. it leaks in some other way to the build, but I couldn't track it's roots. Had someone help me to do it (share the idea of how to track the dependency in sources), I would probably fix the package in a cleaner way. nix-store -qR shows that resulting binary package does depend on libpng, regardless of USE_LIBPNG=0.

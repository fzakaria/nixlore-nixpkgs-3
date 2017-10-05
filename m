From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go builders build in parallel even if you don't ask for parallel builds
Date: Thu, 05 Oct 2017 22:49:31 +0000
Message-ID: <30140.c334613420@nixpkgs.nixlore.dev>
In-Reply-To: <30140@nixpkgs.nixlore.dev>
References: <30140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30140#issuecomment-334613420
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you mean that Go compiler currently does not respect `NIX_BUILD_CORES`, this is true. It can be controlled via a `GOMAXPROCS` environment variable, but I'd set `GOMAXPROCS=NIX_BUILD_CORES` by default only if we also enable parallel building in `buildGoPackage`.

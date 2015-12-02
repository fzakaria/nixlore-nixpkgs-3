From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geolite-legacy: Switch to mirror with stable URLs.
Date: Wed, 02 Dec 2015 13:39:30 +0000
Message-ID: <11395.c161292230@nixpkgs.nixlore.dev>
In-Reply-To: <11395@nixpkgs.nixlore.dev>
References: <11395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11395#issuecomment-161292230
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build ID is incremential and the product ID is constant. What do you mean with "from here to the mirroring script"?

The actual mirroring script is https://gist.github.com/aszlig/7e94a06a037425fb2534 and the product IDs are in the order of the `hydra-build-products` file.

My goal was to avoid having inputs changed too often, so we could use `nixpkgs` as an input, but it would change too regularly then. Except if we use a pinned version of `nixpkgs`. This unfortunately makes it still hard to update the mirroring script, but we could use a single file as its input (and that one doesn't have to rely on anything else in `nixpkgs`).

Another way would be to move finished evaluations to a static location...

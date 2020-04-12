From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] stdenv: support __structuredAttrs, opt-in per package
Date: Sun, 12 Apr 2020 12:22:04 +0000
Message-ID: <85042.c612606203@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042#issuecomment-612606203
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer not to do this currently until the work on stdenv has been stabilised. Only yesterday I pushed more changes to that. Also `nix-shell -A` doesn't have support for strucutured-attrs builds, which I'm planning to look at in the next ~2 weeks. I don't think this makes any sense right now, sorry, maybe in 3-4 weeks but I hope when the larger issue with nix-shell is fixed we might just be able to merge it at once. And we should probably go through an RFC as we're changing `stdenv/mkDerivation` API in places.

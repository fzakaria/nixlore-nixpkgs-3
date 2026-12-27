From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps is broken and should be removed
Date: Sun, 27 Dec 2026 17:36:25 +0000
Message-ID: <605171.c8126384044@nixpkgs.nixlore.dev>
In-Reply-To: <605171@nixpkgs.nixlore.dev>
References: <605171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605171#issuecomment-8126384044
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Talking about the [Scrumplex/pnpm-mirror](https://github.com/Scrumplex/pnpm-mirror?rgh-link-date=2026-12-26T18%3A19%3A10.000Z), another option could be to have the whole sourcecode inside nixpkgs itself, as it was done with nixos-init

The initial revision of my PR above included pnpm-mirror in-tree (called pnpm-fetch-cache before) but someone had suggested to move it out of tree, due to the size of the code and the lockfile.

In general I would like to avoid maintaining tools in-tree that are not strictly NixOS-specific.

I also noticed the tendency for in-tree projects to not be kept up very well, as it's hard to find and adopt neglected projects within nixpkgs.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Thu, 20 Jul 2023 16:24:11 +0000
Message-ID: <49862.c1644225151@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-1644225151
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only switching from `builtins.fetch*` to `pkgs.fetchFromGithub` and other `pkgs.fetchzip`-derived things will not cause a rebuild.

You're right, it's only for these fetchers, but the problem still exists for them: After this PR, `pkgs.fetchFromGitHub` will by default use a non-"source" name, while `builtins.fetchTarball` for the same URL will use "source". And this is a very commonly used fetcher, I can guarantee you it breaks various things out there.

> True. But switching to <hash>-source everywhere in Nixpkgs would cause the same problem of "out-of-tree derivations have broken sourceRoots now".

Yeah I'm not proposing that either. We shouldn't do anything that breaks backwards compatibility generally. Fact remains that this PR breaks backwards compatibility.

Splitting this into smaller agreeable PR's sounds good. Really the only thing that shouldn't be done is changing fetcher derivation names that were previously "source", to something else. Everything else is in principle okay since it doesn't break backwards compat (including the homogenized fetcher names when it wasn't "source" previously).

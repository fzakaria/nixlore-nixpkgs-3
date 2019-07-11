From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Thu, 11 Jul 2019 12:37:01 +0000
Message-ID: <41147.c510467621@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-510467621
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst we need to be careful with interpreting those kind of results. `fetchzip` uses `downloadToTemp`, `postFetch` and `recursiveHash`, and is itself primarily used by `fetchFromGitHub` for which we could use `builtins.fetchGit` (although it really should do shallow clones by then). Other than that `recursivehash` is used primarily by `fetchcrate` and LaTeX, with the latter performing a lot of fetches.

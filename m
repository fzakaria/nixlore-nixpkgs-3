From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 23 Oct 2017 16:43:49 +0000
Message-ID: <30399.c338721318@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-338721318
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple other suggestions regarding this Nix script:

1. We should probably make it futureproof using the `builtins.nixVersion` attribute to warn users that are on Nix 1.12 of the superior version they could be using.
2. Maybe we should simplify it as much as possible; the current version includes extra features that won't be relevant to every user (ideally, I think, we'd be giving the source of a file called `fetchFromGitHub.nix` such that `import fetchFromGitHub.nix` is equivalent to `fetchFromGitHub`). The part where we fetch the stage 2 nixpkgs is not actually relevant to the utility of the script.

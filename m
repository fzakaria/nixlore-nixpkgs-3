From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: improve description of community tools
Date: Fri, 13 Dec 2019 21:23:32 +0000
Message-ID: <75074.c565613421@nixpkgs.nixlore.dev>
In-Reply-To: <75074@nixpkgs.nixlore.dev>
References: <75074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75074#issuecomment-565613421
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @datakurre, could you comment on this pull request regarding documentation on mixing pip2nix python packages with nixpkgs python packages?

@adisbladis I'm also interested in hearing, what makes mixing with nixpkgs' Python package set unsafe? In my understanding it could be very fragile (prone to conflicting paths), but I'm not aware of safety issues.

@ariutta Whenever pip2nix is used to extend nixpkgs' Python packages with a set that includes a package already in nixpkgs, it is very easy to get a result with multiple versions of the same package. That said, I've been trying to maintain pip2nix, because I have been using it for years to develop and build Python-based microservices with my "setup.nix"-project (and most of "setup.nix" is about aligning pip2nix-package set with nixpkgs set to prevent conflicts by duplicates).

Here's an example of my projects that has recently used Nix based Python development environment with reasonable big package sets: https://github.com/robots-from-jupyter/robotkernel

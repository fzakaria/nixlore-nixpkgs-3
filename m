From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add hydraPlatform to all ocaml modules and ocaml versions.
Date: Thu, 17 Mar 2016 19:26:07 +0000
Message-ID: <13976.c198046080@nixpkgs.nixlore.dev>
In-Reply-To: <13976@nixpkgs.nixlore.dev>
References: <13976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13976#issuecomment-198046080
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl We need this to prevent hydra from doing extra work while providing correct platforms information.

I noticed this issue while making an attempt to list all packages available in Nix, which apparently ended-up evaluating the platforms list. As requested by @globin , it would be better to have correct platforms information, and add the hydraPlatforms attribute to filter, instead of using the `or []` notation.

This patch does that, it adds the hydraPlatforms information, such that we do not build where we do not intend to build, and add the platform field, such that we do not get errors while listing all packages.

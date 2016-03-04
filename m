From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: add a --dry-run flag
Date: Fri, 04 Mar 2016 16:57:20 +0000
Message-ID: <13563.c192356939@nixpkgs.nixlore.dev>
In-Reply-To: <13563@nixpkgs.nixlore.dev>
References: <13563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13563#issuecomment-192356939
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha I didn't know about the `NIX_REMOTE=daemon` variable, thanks!

I needed this to use go2nix in a pure shell or a nix-build (it needs to get the hash of a Git repository by using `nix-prefetch-git` but it wasn't working because could not touch the database). Everything is OK with `NIX_REMOTE=daemon`!

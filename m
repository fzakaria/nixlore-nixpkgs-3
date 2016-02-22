From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pass username and password to nix-prefetch-git
Date: Mon, 22 Feb 2016 23:39:02 +0000
Message-ID: <2427.c187439869@nixpkgs.nixlore.dev>
In-Reply-To: <2427@nixpkgs.nixlore.dev>
References: <2427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2427#issuecomment-187439869
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mboes Your idea may not be feasible when building trough the nix daemon. In that setup the environment of the user asking for the build is not known to the daemon.

Seems to me that the Nix way is to add support for a `-A` option in nix-prefetch-git.
This way, you could write `nix-prefetch-git -A mypackage.src` and have the source automatically downloaded with the current user setup.

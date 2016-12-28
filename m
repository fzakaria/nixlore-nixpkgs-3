From: "lverns" <lverns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHC add man pages
Date: Wed, 28 Dec 2016 14:03:38 +0000
Message-ID: <21434.c269481107@nixpkgs.nixlore.dev>
In-Reply-To: <21434@nixpkgs.nixlore.dev>
References: <21434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21434#issuecomment-269481107
X-GitHub-Login: lverns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reasons that aren't particularly clear to me, the man pages and HTML documentation go into the 'doc' output. If you look at the tail end of the output from your build commands, you should see reference to it. [Currently, when one uses `nix-env` to install a package with multiple outputs, they all get installed](http://nixos.org/nixpkgs/manual/#idm140737318250400). So `nix-env -iA ghc` would bring the man pages and the binaries into the user's profile.

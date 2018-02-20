From: "StefanKarpinski" <StefanKarpinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 20 Feb 2018 16:59:03 +0000
Message-ID: <20649.c367044356@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-367044356
X-GitHub-Login: StefanKarpinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Pkg3 package versions are installed at `~/.julia/packages/$name/$slug` where `name` is the name of the package `slug` is derived from `(uuid, git-tree-sha1)` where `uuid` identifies the package and `git-tree-sha1` is the source tree that gets installed. Once this is installed and built (we'd like to get rid of the build step in the future so that it's just a pure source checkout), it is never touched again until it is no longer used anywhere and is removed by package garbage collection. Pkg3 is going to be merged into Julia's main repo as a stdlib package this week and there will be official documentation to follow which should help considerably.

I suspect that this approach should work well with Nix, but I'm not sure. My guess is that a bit less messing with symlinks may be required for Julia with Pkg3 than other systems, but maybe not.

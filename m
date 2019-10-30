From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 20180627-beta -> 20190129-beta
Date: Wed, 30 Oct 2019 11:11:19 +0000
Message-ID: <70973.rc340554248@nixpkgs.nixlore.dev>
In-Reply-To: <70973.rc336791610@nixpkgs.nixlore.dev>
References: <70973@nixpkgs.nixlore.dev> <70973.rc336791610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70973#discussion_r340554248
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meshlab/default.nix b/pkgs/applications/graphics/meshlab/default.nix
> @@ -1,28 +1,36 @@
> [...]
> +, levmar
> +}:
>  
>  let
> -  meshlabRev = "d596d7c086c51fbdfb56050f9c30b55dd0286d4c";
> -  vcglibRev = "6c3c940e34327322507c703889f9f1cfa73ab183";
> +  meshlabRev = "25f3d17b1d1d47ddc51179cb955f3027b7638745";
> +  vcglibRev = "910da4c3e310f2e6557bd7a39c4f1529e61573e5";

Yes, meshlab upstream does not seem to follow a proper release process, and the other dependencies of `vcg` may no longer work when we upgrade it for the purpose of meshlab.

It can often be a challenge to find the commit of `vgclib` that works with meshlab, as from observation developers seem to just push when they have a working one in their local tree; until that process is improved, I think we should use a meshlab-specific vcg here.

I'll add a comment.

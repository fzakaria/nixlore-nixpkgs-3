From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Tue, 17 Dec 2019 16:29:54 +0000
Message-ID: <75031.rc358894909@nixpkgs.nixlore.dev>
In-Reply-To: <75031.rc358740095@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.rc358740095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r358894909
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -267,7 +256,7 @@ rec {
>  
>       'opts' is a list of modules.  Each module has an options attribute which
>       correspond to the definition of 'loc' in 'opt.file'. */
> -  mergeOptionDecls = loc: opts:
> +  mergeOptionDecls = loc: opts: defns:

Hm yeah, I tried out adding a special case for that, but it made the code rather verbose, so much that I don't think it's worth it. Maybe that could be done better though.

From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Tue, 17 Dec 2019 11:29:56 +0000
Message-ID: <75031.rc358740095@nixpkgs.nixlore.dev>
In-Reply-To: <75031.patch.5414b4018bf1@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.patch.5414b4018bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r358740095
X-GitHub-Login: danbst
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

This is more of a comment for thought, not a problem of itself.

The comment above says "In general, there should be only one declaration of each option.". Which makes me think - why do we have to "merge" options declarations if `length opts == 1`? Isn't there a shortcut for this case?

At least, if I comment out `bothHave` checks, I have little speedup.

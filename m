From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 22 Feb 2017 23:27:35 +0000
Message-ID: <22764.rc102602039@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r102602039
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -58,10 +58,7 @@ rec {
>  
>        closed = closeModules (modules ++ [ internalModule ]) ({ inherit config options; lib = import ./.; } // specialArgs);
>  
> -      # Note: the list of modules is reversed to maintain backward
> -      # compatibility with the old module system.  Not sure if this is
> -      # the most sensible policy.
> -      options = mergeModules prefix (reverseList closed);
> +      options = mergeModules prefix (filterModules (specialArgs.modulesPath or "") closed);

nit: This is adding a meaning to a name which used to be ignored by the module system.  Add a paragraph to the existing `specialArgs` comment to describe what is the intended meaning of `modulesPath`.

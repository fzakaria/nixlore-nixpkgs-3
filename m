From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: add fetchSubmodules option
Date: Fri, 18 Nov 2016 17:18:54 +0000
Message-ID: <20518.rc88698943@nixpkgs.nixlore.dev>
In-Reply-To: <20518.patch.a80cacd3ec85@nixpkgs.nixlore.dev>
References: <20518@nixpkgs.nixlore.dev> <20518.patch.a80cacd3ec85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20518#discussion_r88698943
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -203,12 +203,25 @@ in
> [...]
> +  in if fetchSubmodules then
> +    fetchgit ({
> +      inherit name rev fetchSubmodules;
> +      url = "${baseUrl}.git";
> +    } // passthruAttrs)
> +  else
> +    # We prefer fetchzip in cases we don't need submodules as the hash
> +    # is more stable in that case.

Could someone approve this? I'm starting to think the real reason is not hash stability but the speed and saving network usage.

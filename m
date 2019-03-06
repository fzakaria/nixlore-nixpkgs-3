From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 06 Mar 2019 21:23:03 +0000
Message-ID: <56985.rc263141189@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r263141189
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +  explicitSourceFilter =
> +    {
> +      # List of dirs under which all recursively contained files are taken in
> +      # (unless a file is filtered by other arguments).
> +      # Dirs that match explicitly are immediately taken in.
> +      srcDirs ? [],
> +      # Explicit list of files that should be taken in.
> +      srcFiles ? [],

Maybe the names `includeDirs` and `includeFiles` or similar would be a better fit.

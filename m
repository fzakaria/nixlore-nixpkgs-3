From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto8: init at 8.202.08.2
Date: Sat, 23 Mar 2019 05:46:32 +0000
Message-ID: <55156.rc268383382@nixpkgs.nixlore.dev>
In-Reply-To: <55156.rc268383322@nixpkgs.nixlore.dev>
References: <55156@nixpkgs.nixlore.dev> <55156.rc268383322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55156#discussion_r268383382
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/corretto.nix b/pkgs/development/compilers/openjdk/corretto.nix
> @@ -0,0 +1,88 @@
> [...]
> +      (fetchpatch {
> +        url = "http://icedtea.classpath.org/hg/icedtea8/raw-file/cea1a48810dd/patches/pr3597.patch";
> +        sha256 = "1dy79l5jq8npdx35i9aq9xai5lz9k35db65phkvham69ch4564g7";
> +      })
> +
> +      # Some minor patches to OpenJDK to get everything building; taken from:
> +      #   https://github.com/corretto/corretto-8/issues/23
> +      ./corretto.patch

The actual patch isn't a PR on the main repository, but rather a commit from a fork:
https://github.com/dacut/corretto-8/commit/68c43e760ff22dfd94ab6f2c05cea3d53190439a

(EDIT: especially since the patch is so small)

I thought that committing the patch would be more resilient to the fork being deleted or changed, but happy to `fetchpatch` that diff if you'd rather.

From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: init at 2.0
Date: Fri, 01 Jan 2021 15:32:35 +0000
Message-ID: <86599.rc550778838@nixpkgs.nixlore.dev>
In-Reply-To: <86599.rc550492658@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev> <86599.rc550492658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599#discussion_r550778838
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ldgallery/viewer/generate.sh b/pkgs/tools/graphics/ldgallery/viewer/generate.sh
> @@ -0,0 +1,24 @@
> [...]
> +#!nix-shell -i bash -p nodePackages.node2nix
> +
> +# TODO: merge with other node packages in nixpkgs/pkgs/development/node-packages once
> +# * support for npm projects in sub-directories is added to node2nix: https://github.com/svanderburg/node2nix/issues/177
> +# * we find a way to enable development dependencies for some of the packages
> +
> +# Note for maintainers: keep in sync with the ldgallery compiler and sources in ./default.nix
> +TAG="v2.0"

I moved the TAG out as a parameter of the script and added some asserts to ensure that all versions are in sync.

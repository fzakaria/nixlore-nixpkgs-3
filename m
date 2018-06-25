From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use a NixOS module for generating the gdk-pixbuf loaders cache.
Date: Mon, 25 Jun 2018 13:04:46 +0000
Message-ID: <42562.rc197787569@nixpkgs.nixlore.dev>
In-Reply-To: <42562.patch.d9fa88dfe86b@nixpkgs.nixlore.dev>
References: <42562@nixpkgs.nixlore.dev> <42562.patch.d9fa88dfe86b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42562#discussion_r197787569
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/gdk-pixbuf.nix b/nixos/modules/services/x11/gdk-pixbuf.nix
> @@ -0,0 +1,40 @@
> [...]
> +  effectivePackages = unique ([pkgs.gdk_pixbuf] ++ cfg.modulePackages);
> +
> +  # Generate the cache file by running gdk-pixbuf-query-loaders for each
> +  # package and concateating the results.
> +  loadersCache = pkgs.runCommand "gdk-pixbuf-loaders.cache" {} ''
> +    (
> +      for package_dir in ${concatStringsSep " " effectivePackages}; do
> +        GDK_PIXBUF_MODULEDIR="$package_dir/lib/gdk-pixbuf-2.0/2.10.0/loaders" \

Replace the path with `$package/${gdk_pixbuf.moduleDir}`

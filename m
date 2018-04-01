From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Sun, 01 Apr 2018 19:23:28 +0000
Message-ID: <37762.rc178466765@nixpkgs.nixlore.dev>
In-Reply-To: <37762.rc178314510@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev> <37762.rc178314510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#discussion_r178466765
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  # No tests in archive
> +  doCheck = false;
> +   
> +  propagatedBuildInputs = [ cython numpy scipy scikitlearn ];
> +
> +  meta = with lib; {
> +    description = "HDBSCAN - Hierarchical Density-Based Spatial Clustering of Applications with Noise. HDBSCAN is a clustering algorithm with a scikit-learn compatible API; it doesn't require defining the number of clusters sought, and fares well with oddly shaped clusters.";

Should have learned this by now, but its somehow counter-intuitive; fixed now.

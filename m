From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add checkPhase to pythonPackages.astropy and several other related packages
Date: Wed, 24 Jul 2019 19:17:00 +0000
Message-ID: <65295.rc306978988@nixpkgs.nixlore.dev>
In-Reply-To: <65295.rc306529686@nixpkgs.nixlore.dev>
References: <65295@nixpkgs.nixlore.dev> <65295.rc306529686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65295#discussion_r306978988
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
> @@ -6,21 +6,42 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "0zw3xp2rfc6h2v569iqsyvzhfnzp7bfjb7jrj61is1hrqw1cqjrb";
>    };
>  
> +  # Fix tests using conftest.py from HEAD in the upstream GitHub
> +  # repository.
> +  patches = [ ./conftest.patch ];

This is what I did for other packages, but for this one several commits are needed. So rather than fetching multiple commits, I created a single patch from these.

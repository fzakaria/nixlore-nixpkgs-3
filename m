From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.scikit-bio: init at 0.5.4
Date: Sat, 13 Oct 2018 07:52:09 +0000
Message-ID: <48190.rc224952864@nixpkgs.nixlore.dev>
In-Reply-To: <48190.patch.27a6536ca119@nixpkgs.nixlore.dev>
References: <48190@nixpkgs.nixlore.dev> <48190.patch.27a6536ca119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48190#discussion_r224952864
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  buildInputs = [ cython ];
> +  checkInputs = [ coverage ];
> +  propagatedBuildInputs = [ lockfile CacheControl decorator ipython matplotlib natsort numpy pandas scipy hdmedians scikitlearn ];
> +
> +  # remove on when version > 0.5.4
> +  patchPhase = ''

postPatch

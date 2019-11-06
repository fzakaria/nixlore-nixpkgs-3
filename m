From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 06 Nov 2019 21:03:27 +0000
Message-ID: <61253.rc343326016@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r343326016
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +      --replace "scikit-image~=0.14.0" "scikit-image" \
> +      --replace "scikit-learn~=0.19.2" "scikit-learn" \
> +      --replace "ruamel.yaml==0.15" "ruamel.yaml"
> +  '';
> +  /* checkInputs = with python3Packages; [ */
> +      /* py */
> +  /* ]; */
> +  doCheck = false;

probably want to do some tests, seeing as we disregard most of the versioning

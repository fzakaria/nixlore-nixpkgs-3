From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sun, 22 Mar 2020 17:49:16 +0000
Message-ID: <61253.rc396121595@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc343326016@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc343326016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r396121595
X-GitHub-Login: veprbl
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

Should be possible to make it work with `xvfb_run`? If not, please, add a comment explaining the situation.

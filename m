From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Sat, 25 May 2019 23:00:40 +0000
Message-ID: <61253.rc287577184@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r287577184
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +      h5py
> +      imageio
> +      ipython
> +      /* ipython-genutils */
> +      matplotlib
> +      moviepy
> +      numpy
> +      my_opencv

The more normal thing to do with things like this is to take an argument expecting a regular package (`opencv`) and perform the `enableFfmpeg` override inside the package itself, rather than funny-named arguments.

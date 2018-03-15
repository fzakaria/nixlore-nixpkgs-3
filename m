From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Thu, 15 Mar 2018 15:07:41 +0000
Message-ID: <37044.rc174817071@nixpkgs.nixlore.dev>
In-Reply-To: <37044.patch.17c67148b95b@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev> <37044.patch.17c67148b95b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#discussion_r174817071
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  # tensorflow depends on tensorflow_tensorboard, which cannot be
> +  # built at the moment (some of its dependencies do not build
> +  # [htlm5lib9999999 (seven nines) -> tensorboard], and it depends on an old version of
> +  # bleach) Hence we disable dependency checking for now.
> +  installFlags = lib.optional isPy36 "--no-dependencies";
> +
> +  doCheck = false;

Why are the tests disabled? Please include a comment.

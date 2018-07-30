From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Mon, 30 Jul 2018 17:35:16 +0000
Message-ID: <42807.rc206258852@nixpkgs.nixlore.dev>
In-Reply-To: <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r206258852
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  LD_LIBRARY_PATH = lib.makeLibraryPath [ mxnet ];
> +
> +  doCheck = !isPy3k;
> +
> +  # NOTE: We weaken requests requirenments to avoid backporting to
> +  # requests-2.18. Newer version should not cause problems, according the
> +  # changelog. See https://github.com/requests/requests/blob/master/HISTORY.rst
> +  preConfigure = ''

`postPatch`

From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 04 Aug 2018 09:05:16 +0000
Message-ID: <42807.rc207703902@nixpkgs.nixlore.dev>
In-Reply-To: <42807.rc206258805@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.rc206258805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r207703902
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  doCheck = !isPy3k;
> +
> +  # NOTE: We weaken requests requirenments to avoid backporting to
> +  # requests-2.18. Newer version should not cause problems, according the
> +  # changelog. See https://github.com/requests/requests/blob/master/HISTORY.rst
> +  preConfigure = ''
> +    cd python

Done

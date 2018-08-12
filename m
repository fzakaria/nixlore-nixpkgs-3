From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 12 Aug 2018 14:41:49 +0000
Message-ID: <42807.rc209457672@nixpkgs.nixlore.dev>
In-Reply-To: <42807.rc209456842@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.rc209456842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r209457672
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doCheck = !isPy3k;
> +
> +  sourceRoot = "python";
> +
> +  # NOTE: We weaken requests requirenments to avoid backporting to
> +  # requests-2.18. Newer version should not cause problems, according the
> +  # changelog. See https://github.com/requests/requests/blob/master/HISTORY.rst
> +  postPatch = ''

<2.20.0. Done
